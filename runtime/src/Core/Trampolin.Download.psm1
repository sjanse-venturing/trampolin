# Trampolin.Download.psm1 — descarga de los discos (.iso) desde Internet Archive.
# Compatible con Windows PowerShell 5.1. Refleja linux/trampolin/download.py: mismas reglas
# (data\download.json) y misma verificación (tamaño y SHA-1 de games.json, los que publica archive.org).
#
#   Se descarga a <carpeta>\<archivo>.part y se reanuda con Range si la conexión se corta
#   (hasta `retries` intentos seguidos sin avanzar). Solo cuando el tamaño y el SHA-1 coinciden
#   se renombra al nombre final; si no coinciden, se borra.

Set-StrictMode -Version 2.0

$script:SrcRoot = Split-Path -Parent $PSScriptRoot
$script:Settings = $null
$script:DefaultTransport = { param($Url, $Offset, $Timeout) Open-TrHttpStream -Url $Url -Offset $Offset -Timeout $Timeout }

function Get-TrDownloadSettings {
    if (-not $script:Settings) { $script:Settings = ConvertFrom-TrJsonStrict ([IO.File]::ReadAllText((Join-Path $script:SrcRoot 'data\download.json'), [Text.Encoding]::UTF8)) }
    $script:Settings
}

function Get-TrIsoDownloadUrl {
    param([Parameter(Mandatory)][string]$Id)
    $s = Get-TrDownloadSettings
    $base = $(if ($env:TRAMPOLIN_DOWNLOAD_URL) { $env:TRAMPOLIN_DOWNLOAD_URL } else { $s.baseUrl })
    if (-not $base.EndsWith('/')) { $base += '/' }
    $base + [Uri]::EscapeDataString((Get-TrGame $Id).iso.file)
}

function Get-TrDownloadFolder {
    param([Parameter(Mandatory)][string]$Root)
    Join-Path $Root (Get-TrDownloadSettings).folder
}

function Open-TrHttpStream {
    <#
      Transporte real (TLS 1.2, sigue redirecciones). Devuelve @{ Status; Stream; Close }.
      Con $Offset > 0 pide el resto del archivo (206); un servidor sin Range responde 200 con todo.
    #>
    param([string]$Url, [long]$Offset = 0, [int]$Timeout = 30)
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    $req = [Net.HttpWebRequest][Net.WebRequest]::Create($Url)
    $req.UserAgent = 'TrampolinRuntime'
    $req.AllowAutoRedirect = $true
    $req.Timeout = $Timeout * 1000
    $req.ReadWriteTimeout = $Timeout * 1000
    if ($Offset -gt 0) { $req.AddRange($Offset) }
    try { $resp = [Net.HttpWebResponse]$req.GetResponse() }
    catch [Net.WebException] {
        if ($_.Exception.Response) {
            $st = [int]([Net.HttpWebResponse]$_.Exception.Response).StatusCode
            $_.Exception.Response.Close()
            return @{ Status = $st; Stream = $null; Close = {} }
        }
        throw
    }
    $stream = $resp.GetResponseStream()
    @{ Status = [int]$resp.StatusCode; Stream = $stream; Close = { $stream.Dispose(); $resp.Close() }.GetNewClosure() }
}

function Get-TrFileSha1 {
    param([Parameter(Mandatory)][string]$Path)
    $sha = [Security.Cryptography.SHA1]::Create()
    $fs = [IO.File]::OpenRead($Path)
    try { ([BitConverter]::ToString($sha.ComputeHash($fs)) -replace '-', '').ToLowerInvariant() }
    finally { $fs.Dispose(); $sha.Dispose() }
}

function Test-TrIsoFile {
    <# $true si el archivo tiene el tamaño y el SHA-1 del disco del juego. #>
    param([Parameter(Mandatory)][string]$Id, [Parameter(Mandatory)][string]$Path)
    $g = Get-TrGame $Id
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) { return $false }
    if ((Get-Item -LiteralPath $Path).Length -ne [long]$g.iso.size) { return $false }
    (Get-TrFileSha1 $Path) -eq ([string]$g.iso.sha1).ToLowerInvariant()
}

function Format-TrSpeed {
    param([double]$BytesPerSecond)
    if ($BytesPerSecond -ge 1MB) { return ('{0:N1} MB/s' -f ($BytesPerSecond / 1MB)) }
    '{0:N0} KB/s' -f [Math]::Max(1, $BytesPerSecond / 1KB)
}

function Format-TrDuration {
    <# Tiempo aproximado para mostrar: 'menos de 1 min', '12 min', '2 h 5 min'. #>
    param([double]$Seconds)
    $min = [int][Math]::Ceiling($Seconds / 60)
    if ($Seconds -lt 60) { return 'menos de 1 min' }
    if ($min -lt 60) { return "$min min" }
    $h = [Math]::Floor($min / 60); $m = $min % 60
    $(if ($m) { "$h h $m min" } else { "$h h" })
}

function Get-TrDownloadStatus {
    <#
      Texto de progreso: '45 MB de 90 MB · 220 KB/s · faltan unos 3 min (unos 40 min para todos los discos)'.
      $Speed en bytes/s (0 = todavía no se sabe). $ExtraBytes: lo que falta descargar de los discos siguientes.
    #>
    param([long]$Have, [long]$Size, [double]$Speed, [long]$ExtraBytes = 0)
    $t = '{0} de {1}' -f (Format-TrSize $Have), (Format-TrSize $Size)
    if ($Speed -le 0) { return "$t · calculando el tiempo…" }
    $t += ' · ' + (Format-TrSpeed $Speed) + ' · faltan unos ' + (Format-TrDuration (($Size - $Have) / $Speed))
    if ($ExtraBytes -gt 0) { $t += ' (unos ' + (Format-TrDuration (($Size - $Have + $ExtraBytes) / $Speed)) + ' para todos los discos)' }
    $t
}

function Save-TrIsoDownload {
    <#
      Descarga el disco del juego $Id a $Folder y devuelve su ruta. Si ya está descargado y verificado,
      no lo vuelve a bajar. $OnProgress recibe (porcentaje, texto, con velocidad y tiempo restante);
      $Cancel es el hashtable de Start-TrBackground (con .Cancel = $true se detiene y se borra lo
      descargado a medias). $ExtraBytes: tamaño de los discos que se descargan después de este, para
      estimar el tiempo total.
    #>
    param([Parameter(Mandatory)][string]$Id, [Parameter(Mandatory)][string]$Folder, [scriptblock]$OnProgress, $Cancel,
        [scriptblock]$Transport = $script:DefaultTransport, [int]$RetryDelay = 2, [long]$ExtraBytes = 0)
    $s = Get-TrDownloadSettings
    $g = Get-TrGame $Id
    $size = [long]$g.iso.size
    $target = Join-Path $Folder $g.iso.file
    $part = "$target.part"
    $url = Get-TrIsoDownloadUrl $Id
    $progress = { param($p, $m) if ($OnProgress) { & $OnProgress $p $m } }
    $cancelled = { $Cancel -and $Cancel.Cancel }

    New-Item -ItemType Directory -Force -Path $Folder | Out-Null
    if (Test-TrIsoFile -Id $Id -Path $target) { & $progress 100 "$($g.name): disco ya descargado."; return $target }

    Write-TrLog Info "Descargando $Id desde $url"
    $failures = 0
    $buffer = New-Object byte[] 262144
    # Velocidad: se mide desde el primer bloque recibido (la conexión no cuenta); la primera estimación
    # sale de los primeros 2 s y después es un promedio móvil de ventanas de ~1 s. Lo reanudado no cuenta.
    $meter = @{ clock = New-Object Diagnostics.Stopwatch; bytes = 0L; speed = 0.0 }
    try {
        while ($true) {
            $have = $(if (Test-Path -LiteralPath $part) { (Get-Item -LiteralPath $part).Length } else { 0L })
            if ($have -gt $size) { Remove-Item -LiteralPath $part -Force; $have = 0L }
            if ($have -eq $size) { break }
            if (& $cancelled) { throw (New-Object OperationCanceledException) }
            $before = $have
            $meter.bytes = 0L; $meter.clock.Reset()      # la conexión y la espera entre reintentos no cuentan
            try {
                $r = & $Transport $url $have ([int]$s.timeoutSeconds)
                try {
                    if ($r.Status -eq 200) { $have = 0L }
                    elseif ($r.Status -ne 206) { throw (New-Object Net.WebException("el servidor respondió HTTP $($r.Status)")) }
                    $mode = $(if ($have -gt 0) { [IO.FileMode]::Append } else { [IO.FileMode]::Create })
                    $out = New-Object IO.FileStream($part, $mode, [IO.FileAccess]::Write)
                    try {
                        $last = [DateTime]::MinValue
                        while (($n = $r.Stream.Read($buffer, 0, $buffer.Length)) -gt 0) {
                            if (& $cancelled) { throw (New-Object OperationCanceledException) }
                            $out.Write($buffer, 0, $n); $have += $n
                            if (-not $meter.clock.IsRunning) { $meter.clock.Start() }
                            else {
                                $meter.bytes += $n
                                $secs = $meter.clock.Elapsed.TotalSeconds
                                if ($secs -ge $(if ($meter.speed -gt 0) { 1 } else { 2 })) {
                                    $now = $meter.bytes / $secs
                                    $meter.speed = $(if ($meter.speed -gt 0) { 0.7 * $meter.speed + 0.3 * $now } else { $now })
                                    $meter.bytes = 0L; $meter.clock.Restart()
                                }
                            }
                            if ($have -gt $size) { throw (New-TrError 'TR-DSC-002' @{ game = $g.name; reason = 'es más grande que el original' }) }
                            if (([DateTime]::UtcNow - $last).TotalMilliseconds -ge 250) {
                                $last = [DateTime]::UtcNow
                                & $progress ([int](97 * $have / $size)) ("Descargando $($g.name): " + (Get-TrDownloadStatus -Have $have -Size $size -Speed $meter.speed -ExtraBytes $ExtraBytes))
                            }
                        }
                    } finally { $out.Dispose() }
                } finally { & $r.Close }
            } catch {
                if ($_.Exception -is [OperationCanceledException]) { throw }
                if ($_.Exception -is [TrampolinException]) { Remove-Item -LiteralPath $part -Force -ErrorAction SilentlyContinue; throw }
                $e = $_.Exception; while ($e.InnerException) { $e = $e.InnerException }
                $failures++
                Write-TrLog Warn "Descarga de $Id interrumpida (intento $failures): $($e.Message)"
                if ($failures -ge [int]$s.retries) { throw (New-TrError 'TR-DSC-001' @{ game = $g.name; detail = $e.Message } $_.Exception) }
                & $progress ([int](97 * $have / $size)) "Se cortó la descarga de $($g.name). Reintentando…"
                Start-Sleep -Seconds ([Math]::Min(10, $RetryDelay * $failures))
                continue
            }
            if ($have -gt $before) { $failures = 0 }
            elseif (++$failures -ge [int]$s.retries) { throw (New-TrError 'TR-DSC-001' @{ game = $g.name; detail = 'el servidor no envió datos' }) }
        }
        & $progress 98 "Verificando el disco de $($g.name)…"
        $sha = Get-TrFileSha1 $part
        if ($sha -ne ([string]$g.iso.sha1).ToLowerInvariant()) {
            Remove-Item -LiteralPath $part -Force -ErrorAction SilentlyContinue
            throw (New-TrError 'TR-DSC-002' @{ game = $g.name; reason = 'la suma de verificación no coincide' })
        }
        Move-Item -LiteralPath $part -Destination $target -Force
        Write-TrLog Info "Disco de $Id descargado y verificado: $target"
        & $progress 100 "$($g.name): disco descargado."
        $target
    } catch {
        if ($_.Exception -is [OperationCanceledException]) { Remove-Item -LiteralPath $part -Force -ErrorAction SilentlyContinue }
        throw
    }
}

function Remove-TrDownloadedIso {
    <# Borra un disco descargado (y su carpeta si queda vacía). Solo toca archivos dentro de la carpeta de descargas. #>
    param([Parameter(Mandatory)][string]$Root, [Parameter(Mandatory)][string]$Path)
    $folder = Get-TrDownloadFolder $Root
    if (-not (Test-TrSamePath (Split-Path -Parent $Path) $folder)) { return }
    Remove-Item -LiteralPath $Path -Force -ErrorAction SilentlyContinue
    if ((Test-Path -LiteralPath $folder) -and -not (Get-ChildItem -LiteralPath $folder -Force | Select-Object -First 1)) {
        Remove-Item -LiteralPath $folder -Force -ErrorAction SilentlyContinue
    }
}

Export-ModuleMember -Function Format-TrSpeed, Format-TrDuration, Get-TrDownloadStatus, Get-TrDownloadSettings, Get-TrIsoDownloadUrl, Get-TrDownloadFolder, Open-TrHttpStream, Get-TrFileSha1, Test-TrIsoFile,
    Save-TrIsoDownload, Remove-TrDownloadedIso
