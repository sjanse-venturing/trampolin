# download.py — descarga de los discos (.iso) desde Internet Archive.
# Refleja src/Core/Trampolin.Download.psm1: mismas reglas (src/data/download.json) y misma
# verificación (tamaño y SHA-1 de games.json, los que publica archive.org).
#
#   Se descarga a <carpeta>/<archivo>.part y se reanuda con Range si la conexión se corta
#   (hasta `retries` intentos seguidos sin avanzar). Solo cuando el tamaño y el SHA-1 coinciden
#   se renombra al nombre final; si no coinciden, se borra.

import hashlib
import json
import math
import os
import socket
import time
import urllib.error
import urllib.parse
import urllib.request

from . import core
from .errors import TrError, Cancelled, log

USER_AGENT = 'TrampolinRuntime'
_settings = None


def settings():
    global _settings
    if _settings is None:
        with open(os.path.join(core.DATA_DIR, 'download.json'), encoding='utf-8-sig') as f:
            _settings = json.load(f)
    return _settings


def iso_url(gid):
    base = os.environ.get('TRAMPOLIN_DOWNLOAD_URL') or settings()['baseUrl']
    if not base.endswith('/'):
        base += '/'
    return base + urllib.parse.quote(core.game(gid)['iso']['file'], safe='')


def download_folder(root):
    return os.path.join(root, settings()['folder'])


def total_bytes(game_ids=None):
    ids = game_ids if game_ids is not None else [g['id'] for g in core.catalog()]
    return sum(core.game(i)['iso']['size'] for i in ids)


class Response:
    def __init__(self, status, stream=None):
        self.status, self.stream = status, stream

    def close(self):
        if self.stream is not None:
            self.stream.close()


def open_http(url, offset, timeout):
    """Transporte real (sigue redirecciones). Con offset > 0 pide el resto del archivo (206);
    un servidor sin Range responde 200 con todo."""
    headers = {'User-Agent': USER_AGENT}
    if offset:
        headers['Range'] = 'bytes=%d-' % offset
    try:
        r = urllib.request.urlopen(urllib.request.Request(url, headers=headers), timeout=timeout)
    except urllib.error.HTTPError as e:
        e.close()
        return Response(e.code)
    return Response(r.status, r)


def sha1_file(path):
    h = hashlib.sha1()
    with open(path, 'rb') as f:
        for chunk in iter(lambda: f.read(1 << 20), b''):
            h.update(chunk)
    return h.hexdigest()


def is_valid(gid, path):
    """True si el archivo tiene el tamaño y el SHA-1 del disco del juego."""
    iso = core.game(gid)['iso']
    return os.path.isfile(path) and os.path.getsize(path) == iso['size'] and sha1_file(path) == iso['sha1'].lower()


def format_speed(bps):
    if bps >= 1 << 20:
        return ('%.1f MB/s' % (bps / (1 << 20))).replace('.', ',')
    return '%d KB/s' % max(1, round(bps / 1024))


def format_duration(seconds):
    """Tiempo aproximado para mostrar: 'menos de 1 min', '12 min', '2 h 5 min'."""
    if seconds < 60:
        return 'menos de 1 min'
    minutes = math.ceil(seconds / 60)
    if minutes < 60:
        return '%d min' % minutes
    h, m = divmod(minutes, 60)
    return '%d h %d min' % (h, m) if m else '%d h' % h


def status_text(have, size, speed, extra=0):
    """'45 MB de 90 MB · 220 KB/s · faltan unos 3 min (unos 40 min para todos los discos)'.
    speed en bytes/s (0 = todavía no se sabe); extra: lo que falta de los discos siguientes."""
    t = '%s de %s' % (core.format_size(have), core.format_size(size))
    if speed <= 0:
        return t + ' · calculando el tiempo…'
    t += ' · %s · faltan unos %s' % (format_speed(speed), format_duration((size - have) / speed))
    if extra > 0:
        t += ' (unos %s para todos los discos)' % format_duration((size - have + extra) / speed)
    return t


def download_iso(gid, folder, on_progress=None, cancel=None, transport=open_http, retry_delay=2, extra_bytes=0):
    """Descarga el disco del juego a folder y devuelve su ruta. Si ya está descargado y verificado no lo
    vuelve a bajar. on_progress recibe (porcentaje, texto, con velocidad y tiempo restante); cancel es un
    threading.Event (al cancelar se borra lo descargado a medias). extra_bytes: tamaño de los discos que
    se descargan después de este, para estimar el tiempo total."""
    s = settings()
    g = core.game(gid)
    size = g['iso']['size']
    target = os.path.join(folder, g['iso']['file'])
    part = target + '.part'
    url = iso_url(gid)
    progress = on_progress or (lambda p, t: None)
    cancelled = lambda: cancel is not None and cancel.is_set()  # noqa: E731

    os.makedirs(folder, exist_ok=True)
    if is_valid(gid, target):
        progress(100, '%s: disco ya descargado.' % g['name'])
        return target

    log('Info', 'Descargando %s desde %s' % (gid, url))
    failures = 0
    speed = 0.0
    try:
        while True:
            have = os.path.getsize(part) if os.path.exists(part) else 0
            if have > size:
                os.remove(part)
                have = 0
            if have == size:
                break
            if cancelled():
                raise Cancelled()
            before = have
            # Velocidad: se mide desde el primer bloque recibido (la conexión y la espera entre reintentos no
            # cuentan); la primera estimación sale de los primeros 2 s y después es un promedio móvil de
            # ventanas de ~1 s. Lo reanudado no cuenta.
            window_start, window_bytes = None, 0
            try:
                r = transport(url, have, s['timeoutSeconds'])
                try:
                    if r.status == 200:
                        have = 0
                    elif r.status != 206:
                        raise OSError('el servidor respondió HTTP %d' % r.status)
                    last = 0.0
                    with open(part, 'ab' if have else 'wb') as out:
                        while True:
                            chunk = r.stream.read(262144)
                            if not chunk:
                                break
                            if cancelled():
                                raise Cancelled()
                            out.write(chunk)
                            have += len(chunk)
                            if window_start is None:
                                window_start = time.monotonic()
                            else:
                                window_bytes += len(chunk)
                                elapsed = time.monotonic() - window_start
                                if elapsed >= (1 if speed > 0 else 2):
                                    now = window_bytes / elapsed
                                    speed = 0.7 * speed + 0.3 * now if speed > 0 else now
                                    window_start, window_bytes = time.monotonic(), 0
                            if have > size:
                                raise TrError('TR-DSC-002', game=g['name'], reason='es más grande que el original')
                            if time.monotonic() - last >= 0.25:
                                last = time.monotonic()
                                progress(int(97 * have / size), 'Descargando %s: %s' % (
                                    g['name'], status_text(have, size, speed, extra_bytes)))
                finally:
                    r.close()
            except (Cancelled, TrError):
                raise
            except (OSError, socket.timeout, ValueError) as e:
                failures += 1
                log('Warn', 'Descarga de %s interrumpida (intento %d): %s' % (gid, failures, e))
                if failures >= s['retries']:
                    raise TrError('TR-DSC-001', e, game=g['name'], detail=str(e))
                progress(int(97 * have / size), 'Se cortó la descarga de %s. Reintentando…' % g['name'])
                time.sleep(min(10, retry_delay * failures))
                continue
            if have > before:
                failures = 0
            else:
                failures += 1
                if failures >= s['retries']:
                    raise TrError('TR-DSC-001', game=g['name'], detail='el servidor no envió datos')
        progress(98, 'Verificando el disco de %s…' % g['name'])
        if sha1_file(part) != g['iso']['sha1'].lower():
            raise TrError('TR-DSC-002', game=g['name'], reason='la suma de verificación no coincide')
        os.replace(part, target)
        log('Info', 'Disco de %s descargado y verificado: %s' % (gid, target))
        progress(100, '%s: disco descargado.' % g['name'])
        return target
    except (Cancelled, TrError) as e:
        # Si solo se cortó la conexión (TR-DSC-001) queda el .part para reanudar la próxima vez.
        if isinstance(e, Cancelled) or e.code == 'TR-DSC-002':
            try:
                os.remove(part)
            except OSError:
                pass
        raise


def remove_downloaded(root, path):
    """Borra un disco descargado (y su carpeta si queda vacía). Solo toca archivos de la carpeta de descargas."""
    folder = download_folder(root)
    if os.path.normcase(os.path.abspath(os.path.dirname(path))) != os.path.normcase(os.path.abspath(folder)):
        return
    try:
        os.remove(path)
    except OSError:
        pass
    try:
        os.rmdir(folder)
    except OSError:
        pass
