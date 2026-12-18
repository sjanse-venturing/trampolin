# Trampolín Runtime — Guía para el usuario

Trampolín Runtime permite jugar los juegos clásicos **Trampolín** (Anaya / Knowledge Adventure, 1995-1998) en **Windows 10 y Windows 11** de 64 bits y en el **Steam Deck** (o en Linux con Steam), sin máquinas virtuales y sin cambiar la configuración de tu computadora.

Las partidas se pueden **sincronizar solas entre tus equipos** (por ejemplo, la PC con Windows y el Steam Deck), con una carpeta compartida o con Google Drive (ver la sección 6), o **pasar a mano** con un archivo (sección 7). En Windows los juegos también se pueden agregar a **Steam** para abrirlos desde Big Picture o **Steam Link** (sección 3).

Juegos incluidos (necesitás sus discos en formato `.iso`):

| Juego | Edad |
|---|---|
| Educación Infantil – Primeros Pasos | 2 a 3 años |
| Educación Infantil – 1° Ciclo | 3 a 4 años |
| Educación Infantil – Primera Infancia | 4 años |
| Educación Infantil – 2° Ciclo | 5 años |
| Educación Primaria – 1° Ciclo | 6 a 7 años |
| Educación Primaria – 2° Ciclo | 7 a 8 años |
| Educación Primaria – 5° Curso | 8 a 9 años |
| Educación Primaria – 6° Curso | 9 a 10 años |

---

## 1. Qué necesitás

- Windows 10 u 11 de 64 bits, **o** un Steam Deck (ver la sección 5 para el Steam Deck).
- **Conexión a Internet** para que el asistente descargue los discos de los juegos desde [Internet Archive](https://archive.org/details/trampolin_anaya) (hasta 2,4 GB, solo los juegos que elijas). Si ya tenés los discos como archivos `.iso` (o el archivo `trampolin_anaya.zip` que los contiene), podés usarlos sin descargar nada.
- Espacio libre: unos **2,5 GB** para los 8 juegos copiados a la computadora, más lugar para el disco más grande (0,5 GB) mientras se descarga. Si usás tus propios `.iso` desde donde están, alcanza con unos 100 MB.
- **No** hace falta ser administrador ni instalar nada más.

## 2. Instalar

1. Descomprimí el archivo `TrampolinRuntime-x.y.z.zip` en cualquier carpeta (por ejemplo, en *Descargas*).
2. Hacé **doble clic en `Trampolin.cmd`**.
3. Seguí el asistente:
   1. **Bienvenida**: revisa que la computadora sea compatible. Si todo está en verde, presioná *Siguiente*.
   2. **¿De dónde sacamos los discos?**: dejá marcado **Descargarlos de Internet Archive** (recomendado). Si ya tenés los discos, elegí **Ya los tengo en esta computadora**, indicá la carpeta con los `.iso` y presioná *Buscar*; si solo tenés el `.zip`, usá *Extraer el ZIP…*.
   3. **Elegí los juegos**: de entrada no hay ninguno marcado; marcá los que quieras (o presioná *Todos*). Si descargás, solo se bajan los discos de los juegos marcados.
   4. **¿Dónde instalar?**: dejá la carpeta sugerida o elegí otra con una **ruta corta y sin caracteres especiales** (por ejemplo, `C:\Trampolin`). Elegí también si querés **copiar los juegos completos** (recomendado: después no necesitás los `.iso`) o **usar los `.iso`** desde donde están.
   5. **Pantalla**: *Ajustar a la pantalla* (recomendado), *Doble de tamaño* o *Tamaño original*. Si tenés Steam, podés marcar **Agregar también a Steam** (ver la sección 3).
   6. **Resumen** → *Instalar*. Cada disco se descarga, se verifica (que sea idéntico al original) y se instala; mientras tanto se ve la velocidad y cuánto falta para ese disco y para todos. Si la conexión se corta, la descarga sigue desde donde quedó. Según tu conexión puede tardar bastante (con 2 Mbit/s, más o menos 1 hora por GB). Podés cancelar en cualquier momento: se deshace solo el juego que se estaba descargando o copiando.
4. Al terminar, presioná **Abrir la biblioteca**.

## 3. Jugar

- Desde la **Biblioteca Trampolín** (menú Inicio → *Trampolín* → *Biblioteca Trampolín*): presioná **▶ Jugar** en el juego que quieras.
- O directamente desde los accesos directos del menú Inicio (carpeta **Trampolín**) o del Escritorio.

Para salir de un juego, usá la salida del propio juego (por ejemplo, la flecha roja o el cartel **SALIDA**). Al cerrarse, vuelve la biblioteca.

> Los juegos se ven en pantalla completa con bordes negros a los costados: es normal, son juegos de formato 4:3.

### Desde Steam, Big Picture o Steam Link (Windows)

Si usás Steam en la PC, podés agregar la biblioteca y los juegos como juegos «no de Steam» y abrirlos desde **Big Picture** o desde **Steam Link** (en el celular, la tablet o la TV), con el control.

1. Marcá **Agregar también a Steam** al instalar, o presioná **Agregar a Steam** en la biblioteca. Si Steam está abierto, Trampolín lo cierra un momento y lo vuelve a abrir.
2. En Steam, los juegos aparecen en la biblioteca, dentro de *No de Steam*, con su ícono y sus imágenes (portada, cabecera y fondo), que Trampolín arma a partir de cada disco.
3. **Control:** los juegos se manejan con el mouse. En Steam elegí el juego → ⚙ → *Administrar* → *Configuración del control* y usá la plantilla **Teclado y mouse** (o **Gamepad con mouse**): el stick o el trackpad mueve el puntero y un gatillo o botón hace clic. En Steam Link con pantalla táctil también podés tocar donde quieras hacer clic.
4. Si instalás o desinstalás juegos después, volvé a presionar **Agregar a Steam** para actualizar la lista.

## 4. Opciones y mantenimiento

En la biblioteca, el botón **···** de cada juego ofrece:

- **Reparar**: vuelve a copiar los archivos del juego sin tocar las partidas guardadas. Si el disco ya no está (por ejemplo, porque se descargó y se borró al instalar), ofrece descargarlo de nuevo o buscarlo en la computadora.
- **Copia de seguridad de las partidas**: guarda un `.zip` en *Documentos\Trampolín - partidas*.
- **Importar partidas…**: trae partidas desde un `.zip` (ver la sección 7).
- **Abrir la carpeta del juego**.
- **Desinstalar…**: borra el juego (antes guarda una copia de las partidas).

Abajo hay botones para **Agregar juegos…**, **Partidas ▾** (*Exportar todas las partidas…*, *Importar partidas…*, *Abrir la carpeta de copias*), **Sincronización…** (sección 6), **Agregar a Steam**, cambiar el **tamaño de pantalla** (*Opciones…*), ver esta **Ayuda** y **Ver registro** (para pedir ayuda técnica).

### Actualizaciones

Trampolín se actualiza solo. Al abrir la biblioteca o un juego (también desde Steam o un acceso directo), si hay una versión nueva publicada aparece **«Hay una versión nueva de Trampolín»** con la lista de novedades:

- **Actualizar** la descarga, la verifica y la instala en unos segundos, y Trampolín se vuelve a abrir solo (si estabas abriendo un juego, sigue con el juego). Los juegos y las partidas no se tocan.
- **Ahora no** sigue con la versión que tenés; se vuelve a ofrecer la próxima vez.

Hace falta Internet solo para buscar y descargar la actualización; sin conexión, Trampolín funciona igual. Las versiones y sus novedades están en la página del proyecto en GitHub (*Releases*).

## 5. Steam Deck (y Linux)

### Qué necesitás

- Un Steam Deck (o una computadora con Linux y Steam).
- **Proton 10.0**, que se instala desde Steam: *Biblioteca* → *Herramientas* (o buscá «Proton 10.0») → *Instalar*. Con versiones más nuevas algunos juegos pueden quedar con la pantalla en negro.
- Internet para descargar los discos (o tus propios `.iso` / `trampolin_anaya.zip`) y unos **3,1 GB** libres: en el Steam Deck los juegos siempre se copian completos, y mientras se descarga cada disco hace falta lugar para él.

### Instalar (en el Modo Escritorio)

1. Pasá al **Modo Escritorio**: botón *Steam* → *Apagar* → *Cambiar al escritorio*.
2. Si vas a usar tus propios `.iso`, copialos al Steam Deck (por ejemplo, en *Descargas*) con un pendrive, una tarjeta SD o por la red. Si no, no hace falta: el asistente los descarga.
3. Descomprimí `TrampolinRuntime-x.y.z.zip` (clic derecho → *Extraer* → *Extraer aquí*).
4. Entrá en la carpeta y abrí **`trampolin.sh`** (doble clic → *Ejecutar*). Si en vez de abrirse se muestra el texto del archivo: clic derecho → *Propiedades* → *Permisos* → marcá *Es ejecutable*, o abrí *Konsole* en esa carpeta y escribí `sh trampolin.sh`.
5. Seguí el asistente, igual que en Windows. La carpeta sugerida es `/home/deck/Trampolin`; si usás una tarjeta SD, tiene que estar formateada por el Steam Deck.
6. En la pantalla *¿Cómo se ven los juegos?* dejá marcado **Agregar los juegos a Steam**. Al terminar, el asistente cierra Steam un momento y lo vuelve a abrir.

Los juegos también quedan en el menú de aplicaciones del escritorio (*Juegos*) y en la **Biblioteca Trampolín**.

### Jugar en el Modo Juego

- Volvé al Modo Juego (ícono *Volver al Modo Juego* del escritorio). Los juegos están en *Biblioteca* → *No de Steam* (y en la colección **Trampolín**), cada uno con su ícono y su portada.
- **Controles:** el **trackpad derecho** mueve el puntero y se hace clic **presionando el trackpad**. También podés **tocar la pantalla** donde quieras hacer clic. Si un juego pide escribir (el nombre del jugador), apretá *Steam* + *X* para abrir el teclado.
- Si los controles no responden como mouse: en Steam, juego → ⚙ → *Controlador* → elegí una plantilla de **teclado y mouse** (en esas plantillas el gatillo derecho también hace clic).
- Para salir, usá la salida del propio juego (flecha roja o **SALIDA**) o el botón *Steam* → *Salir del juego*.

### Si se agregaron juegos después

Abrí la Biblioteca Trampolín en el Modo Escritorio y presioná **Agregar a Steam** para actualizar los accesos.

## 6. Sincronizar las partidas entre equipos (automático)

Con la sincronización activada, **al abrir un juego** se usa la partida más reciente de todos tus equipos (Windows, Linux o Steam Deck), y **al cerrarlo** se guarda la tuya. Así, por ejemplo, un chico puede jugar en la PC y seguir en el Steam Deck desde el mismo punto.

Se configura en la Biblioteca Trampolín → **Sincronización…**, en cada equipo. Hay dos formas:

### Opción A: una carpeta sincronizada (la más simple)

Elegí una carpeta que ya se copie sola entre tus equipos: la de **Google Drive para escritorio** (*Mi unidad*), **OneDrive**, **Dropbox**, **Syncthing**, una carpeta de red o incluso un **pendrive** que lleves de un equipo al otro. Trampolín guarda ahí una subcarpeta `Trampolin-sync` con un archivo por juego. Trampolín no se conecta a internet: de eso se encarga el programa de sincronización.

1. **Sincronización…** → **Carpeta sincronizada**. Trampolín ya propone una: la de Google Drive para escritorio, OneDrive o Dropbox si los encuentra (en el Steam Deck, la de Syncthing, `~/Sync`), o si no la carpeta de partidas del equipo. Si querés otra, usá **Examinar…**.
2. Presioná **Probar conexión** y después **Guardar**.
3. Repetí lo mismo en los otros equipos, eligiendo la misma carpeta sincronizada.

En el **Steam Deck** no hay Google Drive para escritorio. Las opciones más simples son:

- **Syncthing** (gratis, sin cuentas): instalalo desde *Discover* (por ejemplo, «Syncthing» o «SyncThingy») en el Modo Escritorio y en la PC, y compartí una carpeta entre los dos.
- **rclone** (para usar Google Drive, OneDrive o Dropbox): permite montar la nube como una carpeta. Es más técnico.
- O usá la opción B, que no necesita programas extra.

### Opción B: Google Drive

Trampolín se conecta directamente con tu cuenta de Google. Las partidas se guardan en una **carpeta privada de la app**: no aparecen en tu Drive ni las puede ver nadie más.

1. **Sincronización…** → **Google Drive** → **Vincular…**.
2. Aparece un código. En el celular o en la computadora, entrá a `google.com/device`, iniciá sesión con tu cuenta y escribí el código. Esto funciona también en el Steam Deck en Modo Juego: el código se autoriza desde el celular.
3. Presioná **Guardar**. Repetí en los otros equipos con **la misma cuenta**.

Para dejar de usarla: **Sincronización…** → **Desvincular**. No se borra nada.

> **Si dice «Falta habilitar el acceso a Google»:** hay que registrar Trampolín en Google Cloud una sola vez (es gratis). Tocá **Cómo habilitarlo…**: la ventana tiene los pasos, un botón para abrir Google Cloud y otro para copiar el permiso. Al final pegás el *ID de cliente* y el *secreto* y presionás *Guardar*. En resumen:
>
> 1. En Google Cloud, creá un proyecto y habilitá **Google Drive API**.
> 2. En **Pantalla de consentimiento de OAuth**: tipo *Externo*, agregá el permiso `https://www.googleapis.com/auth/drive.appdata` y tocá **Publicar app** (si queda «en prueba», el permiso vence a los 7 días).
> 3. En **Credenciales** → **Crear credenciales** → **ID de cliente de OAuth**, elegí **TVs y dispositivos de entrada limitada**.
> 4. Pegá el ID y el secreto en Trampolín. En los otros equipos podés usar los mismos.
>
> Mientras tanto podés usar la opción A.

### Cómo funciona

- **Gana la partida más reciente** de cada juego, según la última vez que se guardó en algún equipo.
- **Nunca se pierde una partida:** antes de reemplazar las partidas de un equipo se guarda una copia en *Documentos\Trampolín - partidas*. Si dos equipos jugaron sin conexión, la partida que pierde también queda ahí (`<juego>-conflicto-<equipo>-<fecha>.zip`) y se puede importar con *Importar partidas…*.
- **Si no hay conexión al abrir un juego**, aparece un aviso con la causa. Podés **Reintentar**, **Jugar igual** con la partida de ese equipo, o **Cerrar** para no jugar.
- **Si no se puede guardar al cerrar el juego**, aparece un aviso con la causa (sin internet, carpeta desconectada, Drive lleno…). La partida queda en el equipo y se sube la próxima vez. **Sincronizar ahora** sube y baja todo de una vez.
- **Seguridad:** todo lo que llega de la sincronización se revisa antes de usarlo. Tiene que ser una partida de ese juego, con los nombres, tamaños y contenido esperados, y no puede ser un programa. Si algo no pasa el control, no se usa y se avisa: «Partida rechazada por seguridad».
- En la ventana de **Sincronización…** se ve, juego por juego, la fecha de la partida de ese equipo, la última sincronización y si hay algo pendiente.

## 7. Pasar las partidas a otra computadora (a mano)

Sirve para llevar las partidas de la PC con Windows al Steam Deck (o al revés, o de una PC a otra) sin usar la sincronización.

1. En la computadora **de origen**, abrí la Biblioteca Trampolín → **Partidas ▾** → **Exportar todas las partidas…** y elegí dónde guardarlas (por ejemplo, un pendrive). Se crea un archivo `trampolin-partidas-<fecha>.zip`.
2. Copiá ese archivo a la otra computadora (pendrive, tarjeta SD, la nube o la red).
3. En la computadora **de destino**, instalá los mismos juegos, abrí la Biblioteca Trampolín → **Partidas ▾** → **Importar partidas…** y elegí el `.zip`.

Al importar:

- Las partidas que ya había en la computadora de destino **se reemplazan**, pero antes se guarda una copia en *Documentos/Trampolín - partidas*. Si te equivocaste, importá esa copia.
- Los juegos que no están instalados se saltean (instalalos y volvé a importar).
- También se pueden importar las copias de un solo juego que hace **Copia de seguridad de las partidas** (o *Desinstalar*), incluso las hechas con versiones anteriores.
- Cerrá los juegos antes de importar.

## 8. Problemas frecuentes

| Problema | Qué hacer |
|---|---|
| **«No encontramos los discos»** | Elegí la carpeta que contiene los archivos `.iso`. Si tenés el `.zip`, usá *Extraer el ZIP…*. |
| **«El archivo … no parece un disco válido»** | La imagen está dañada o incompleta. Volvé a descargarla o copiarla. |
| **«Carpeta no compatible» / «Ruta demasiado larga»** | Los juegos son de 1997: usá una carpeta corta y sin acentos ni símbolos, como `C:\Trampolin`. |
| **«No hay espacio suficiente»** | Liberá espacio, elegí otra unidad o usá la opción *Usar los discos (.iso)*. |
| **«Falta el disco del juego»** | Elegiste *usar los .iso* y moviste o borraste el archivo. Presioná *Buscar el archivo…* e indicá dónde está. |
| **«El juego se cerró al iniciar»** | Usá **Reparar**. Si sigue pasando, mirá la fila siguiente. |
| **«Un antivirus bloquea…» / «No se pudo iniciar»** | Para funcionar en Windows moderno, Trampolín Runtime agrega una pequeña capa de compatibilidad al juego (`trhook.dll`). Algunos antivirus la confunden con algo peligroso. Agregá la carpeta de instalación a las excepciones del antivirus. |
| **«Couldn't save data to file» al escribir el nombre** (Educación Infantil) | Está corregido desde la versión 1.0.1 de Trampolín Runtime: actualizá a esa versión o a una posterior. |
| **«No se pudo descargar la actualización» / «La actualización llegó dañada»** | Seguís con la versión que tenías y podés jugar normalmente. Revisá la conexión a Internet: se vuelve a ofrecer la próxima vez que abras Trampolín. Si el aviso se repite, descargá la versión nueva a mano desde la página del proyecto en GitHub (*Releases*), descomprimila y abrí su `Trampolin.cmd` (o `trampolin.sh`). |
| **«La versión instalada es más vieja»** | Descomprimiste una versión nueva, pero los accesos directos, el menú Inicio y Steam siguen abriendo la instalada. Presioná **Actualizar** (los juegos y las partidas no se tocan). El aviso aparece al jugar desde la Biblioteca de la versión nueva y también desde los accesos directos o Steam, si alguna vez abriste la versión nueva. Si elegís *Jugar sin actualizar*, los accesos directos y Steam no vuelven a preguntar por esa versión; la Biblioteca sí. |
| **No se escucha la música** | Verificá el volumen de Windows y que haya un dispositivo de salida de audio activo. |
| **Ya hay un juego abierto** | Solo se puede jugar a uno por vez. Cerralo antes de abrir otro. |
| **Steam Deck: el juego queda con la pantalla en negro** | Instalá **Proton 10.0** desde Steam (*Biblioteca* → *Herramientas*). En la Biblioteca Trampolín → *Opciones…* → *Versión de Proton* elegí *Automática* o *Proton 10.0*. |
| **Steam Deck: «Falta Proton»** | Instalá Proton 10.0 desde Steam y volvé a abrir la Biblioteca Trampolín. |
| **Steam Deck: los juegos no aparecen en Steam** | En el Modo Escritorio, abrí la Biblioteca Trampolín y presioná **Agregar a Steam** (cierra Steam un momento). |
| **«Sin conexión a Internet»** (sincronización) | Revisá la conexión. Podés presionar *Jugar igual*: al cerrar el juego se intenta guardar de nuevo, o usá *Sincronización…* → *Sincronizar ahora* más tarde. |
| **«No se puede usar la carpeta de sincronización»** | La carpeta elegida no existe o no está conectada (pendrive, disco de red, Google Drive para escritorio cerrado). Conectala o elegí otra en *Sincronización…*. |
| **«Hay que volver a vincular Google Drive»** | Se venció o se quitó el permiso. Presioná *Volver a vincular…* y repetí el código. |
| **«Partida rechazada por seguridad»** | El archivo de ese juego en la sincronización está dañado o no es una partida de Trampolín. Tus partidas no se tocaron. Al cerrar el juego se reemplaza por la tuya. |
| **Windows: los juegos no aparecen en Steam** | Presioná **Agregar a Steam** en la biblioteca (cierra Steam un momento). Iniciá sesión en Steam al menos una vez antes. |
| **Steam Link: el control no mueve el puntero** | En Steam, juego → ⚙ → *Administrar* → *Configuración del control* → plantilla **Teclado y mouse**. |
| **«No es una copia de partidas»** | El `.zip` elegido no tiene partidas de Trampolín. Elegí uno creado con *Exportar todas las partidas* o *Copia de seguridad de las partidas*. |
| **Cualquier otro error** | En el mensaje de error presioná **Copiar informe** y envialo a quien te ayude con la computadora. El registro completo está en `<carpeta de instalación>\logs`. |

## 9. Desinstalar todo

1. En la biblioteca, desinstalá cada juego (*···* → *Desinstalar…*). Las partidas quedan guardadas en *Documentos\Trampolín - partidas*.
2. Borrá la carpeta de instalación (por defecto `%LOCALAPPDATA%\Trampolin` en Windows, `/home/deck/Trampolin` en el Steam Deck).
3. Windows: borrá la carpeta del menú Inicio *Trampolín* si quedó vacía. Si agregaste los juegos a Steam, en Steam: clic derecho en cada uno → *Administrar* → *Eliminar acceso directo*. La configuración (y la vinculación con Google Drive) está en `%LOCALAPPDATA%\Trampolin`. Steam Deck: en Steam, clic derecho en cada juego de la colección *Trampolín* → *Administrar* → *Eliminar acceso directo*, y borrá la carpeta `/home/deck/.local/share/trampolin`.

Trampolín Runtime **no** modifica el registro de Windows, la carpeta `C:\Windows` ni la configuración de pantalla.

## 10. Privacidad y aviso legal

- Todo funciona sin conexión a internet. No se envía ningún dato, salvo que actives la sincronización con **Google Drive**: en ese caso, al abrir y cerrar cada juego se envían a **tu** cuenta de Google solo los archivos de partida de ese juego, a una carpeta privada de la app (Trampolín solo pide acceso a esa carpeta, no a tus archivos). El permiso se guarda cifrado en el equipo y se quita con *Desvincular* (o desde la configuración de seguridad de tu cuenta de Google).
- Con la opción *Carpeta sincronizada*, Trampolín solo escribe en la carpeta elegida; la copia a otros equipos la hace el programa de sincronización que elijas.
- Los juegos *Trampolín* son propiedad de sus respectivos titulares (Knowledge Adventure / Anaya). Trampolín Runtime **no incluye los juegos**: usa los discos que vos aportás.
- `WING32.DLL`, `trhook.dll` y `trlaunch.exe` son componentes propios de compatibilidad: reemplazan la biblioteca WinG de 1994 y adaptan los juegos al Windows actual (pantalla, sonido y archivos) sin modificar los juegos originales. En el Steam Deck se ejecutan dentro de **Proton**, la capa de compatibilidad de Steam.
