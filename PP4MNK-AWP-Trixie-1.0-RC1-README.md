# AWP Desktop Alchemy — PP4MNK Trixie XFCE Fusilli Edition 1.0 RC1
**2027-01-01 · Debian 13 / Trixie64 XFCE Fusilli · X11**

Adaptation of the original **AWP Automated Wallpaper** by Otto Wedel Scriba / wedel-tech-art.
Upstream: https://github.com/wedel-tech-art/awp-automated-wallpaper
Commit: `939ae1d22cfa42c5776d63e746bff53db13edf7a`.

This is a release candidate, not an upstream official release. Original application and assets are credited to their creators. The original source is MIT; third-party themes/assets retain their own licenses (see the packaged UPSTREAM-README.md and license texts). The unreferenced upstream awp-logos.tar.gz archive is not bundled to save space; logos used by the engines are retained.

## ES — Instalación

### Opción A: normal (.deb)
En Debian con APT, ejecuta desde el directorio de descargas:

```bash
apt install --no-install-recommends ./pp4mnk-awp-trixie_1.0~rc1-1_all.deb
```

En una instalación Debian que no sea root, antepón sudo. En Puppy/Trixie64, donde normalmente eres root, no es necesario. También puedes instalar el .deb con el gestor de paquetes si reconoce sus dependencias.

Si quieres el conjunto original de utilidades Qt6 y todas las opciones de generación:

```bash
apt install python3-pyqt6 librsvg2-bin imagemagick rsync bc libnotify-bin
```

Para el modo ligero GTK3 son necesarios: Python 3, PyGObject GTK3, Pillow, xfconf, xfdesktop, xprop, xwininfo y xrandr. No es necesario instalar systemd, GVFS, UDisks2 ni un nuevo gestor de ventanas. No uses pip para sustituir los paquetes del sistema.

### Opción B: portable para Puppy (si dpkg no tiene registradas dependencias que ya funcionan)
Descarga el mismo .deb y el script portable en el mismo directorio:

```bash
bash PP4MNK-AWP-Trixie-Portable-Install.sh ./pp4mnk-awp-trixie_1.0~rc1-1_all.deb
~/.local/bin/pp4mnk-awp
```

Instala exclusivamente en ~/.local/opt/pp4mnk-awp, ~/.local/bin y ~/.local/share/applications; no toca la base de datos de dpkg ni sustituye archivos del sistema. Comprueba los requisitos reales; si falta Pillow, GTK3 o XFCE, no continúa. No instales simultáneamente ambas variantes.

## Primer arranque

1. Abre **AWP Trixie – Fondos y temas** desde el menú de configuración, o ejecuta `pp4mnk-awp` (portable: `~/.local/bin/pp4mnk-awp`).
2. Se prepara el directorio ~/awp y un preset trixie-xfce con dos imágenes de demostración por escritorio detectado. Si tu cubo no se detecta correctamente, consulta el diagnóstico y crea un preset con el número de caras que corresponda.
3. Selecciona cada cara en Desktop / cube face, elige una carpeta (JPG, JPEG, PNG, WebP o AVIF reconocido; la decodificación real depende de los loaders de XFCE), modo de orden, escala e intervalo. Pulsa **Save face** antes de seleccionar otra.
4. Si quieres rotación, activa **Auto-rotate**. Pulsa **Apply & start**. Este botón guarda la cara seleccionada y activa el preset; solo se aplica la cara que realmente esté visible.
5. Con **Previous / Next** cambias la imagen de la cara actual. **Stop** detiene el daemon. **Restore desktop** detiene AWP, desactiva el autoarranque y repone los valores de XFCE que AWP guardó antes de modificarlos.
6. **Start at login** crea una entrada XDG de autoarranque; si tu sesión Puppy no ejecuta XDG autostart, inicia manualmente AWP o añade el comando `pp4mnk-awp --resume` a tu arranque XFCE. La opción debe estar marcada para que --resume actúe.

## Posibilidades

- Gestión de distintos presets (trabajo, multimedia, desarrollo...).
- Carpetas de imágenes independientes por workspace/cara; navegación y rotación secuencial/aleatoria, orden por nombre o fecha, intervalos configurables desde 5 s.
- Escala centrada, ajustada, ampliada, estirada, mosaico o spanning (según XFCE).
- Detección X11 de escritorios EWMH y viewports según geometría de raíz; admite dos monitores o más con el mismo fondo seleccionado en cada salida. No implica soporte de vídeo ni fondos independientes por monitor.
- Previsualización, generación original AWP a partir de plantillas y color con las dependencias opcionales.
- Temas GTK, iconos y cursores instalados o cocinados por Baker/Bath. En el gestor GTK3, dejar vacío significa conservar el tema actual. Los temas XFWM solamente se aplican si se detecta realmente XFWM4, nunca se sustituye Rotini/Fusilli.
- Wini (presets), Baker (temas), Bath (personalización), DAB (dashboard) y Launcher originales accesibles desde el gestor GTK3 con PyQt6.
- Paletas Qt6/KDE originales se generan en RAM; para proteger tu perfil, no se reescribe qt6ct.conf ni se instalan automáticamente enlaces de color globales. La integración Qt/KDE a nivel de sesión es manual.
- No se toca el icono del panel ni se asume que Whisker sea plugin-1.
- Diagnóstico y log. Configuración inicial sin modificar el escritorio hasta activar un preset.

## CLI (también adaptable a AppStarter y Thunar)
```bash
pp4mnk-awp --doctor
pp4mnk-awp status
pp4mnk-awp setup trixie-cubo --count 4
pp4mnk-awp start trixie-cubo --mode light
pp4mnk-awp start trixie-cubo --mode full
pp4mnk-awp next
pp4mnk-awp prev
pp4mnk-awp toggle
pp4mnk-awp stop
pp4mnk-awp restore
```
Light = cambio por workspace, sin rotación temporal; full = cambio por workspace + rotación. Para AppStarter: `AWP Trixie|preferences-desktop-wallpaper|pp4mnk-awp`. En variante portable utiliza la ruta absoluta de ~/.local/bin/pp4mnk-awp.

Diagnóstico del cubo:
```bash
xprop -root _NET_CURRENT_DESKTOP _NET_NUMBER_OF_DESKTOPS _NET_DESKTOP_VIEWPORT _NET_DESKTOP_GEOMETRY
xwininfo -root
xfconf-query -c xfce4-desktop -l
```
Si no varía _NET_DESKTOP_VIEWPORT al girar el cubo y _NET_CURRENT_DESKTOP queda fijo, no es posible distinguir las caras con este backend EWMH; envía la salida de esos comandos en dos caras. No conviene aplicar parches a ciegas al gestor de ventanas.

## Datos y desinstalación

Los datos y scripts de uso se encuentran en ~/awp (en Puppy normalmente /root/awp). Las plantillas grandes y la biblioteca de iconos se leen de la instalación, con enlaces simbólicos en ~/awp. El paquete NO sobrescribe un ~/awp preexistente sin su marcador de instalación; si ya tenías AWP, detén la versión anterior y renombra su directorio para conservarlo antes de iniciar este port. No uses dos instancias de diferentes versiones en la misma sesión.

Antes de eliminar el paquete: `pp4mnk-awp restore` (restaura los ajustes administrados y para el daemon). Después, `apt remove pp4mnk-awp-trixie`. Se conservan tus presets y datos en ~/awp. En modo portable elimina únicamente la instalación ~/.local/opt/pp4mnk-awp, el lanzador ~/.local/bin/pp4mnk-awp y el archivo ~/.local/share/applications/pp4mnk-awp-portable.desktop después de parar/restaurar. Conserva ~/awp si quieres guardar tus presets; los enlaces de plantillas quedarán sin destino hasta reinstalar el paquete. AWP no desinstala temas de usuario automáticamente.

## Validación y límites de RC1

Pruebas efectuadas en entorno Debian 13: compilación de scripts Python, sintaxis shell, creación de preset e imágenes reales, integración simulada de dos salidas XFCE, vista de cubo 1→3, avance, temporizador, parada y restauración. Se verificó generación raster sin logo del motor original, 1920x1080. El entorno de pruebas no permite levantar Xorg ni D-Bus por restricciones de sockets; no dispone de PyQt6 ni rsvg-convert. Por ello, no se ha verificado ejecutando una sesión real XFCE/Fusilli ni los diálogos Qt6 o la cocción completa de temas. La compatibilidad visual final del cubo, spanning y las herramientas opcionales requiere la prueba en tu Trixie64 completo. Usa RC1 inicialmente con fondos, sin cambiar temas.

## EN — Summary

AWP Trixie is an independent compatibility port of AWP Desktop Alchemy, optimized for XFCE 4.20 and X11 viewport-based desktop cubes. It retains the upstream tools and adds a lightweight GTK3 control center, native xfconf wallpaper application, protected/session-local runtime state, optional theme switching, safe restore, XDG autostart and automatic first-run demo presets. No desktop or window-manager replacement is performed. Install the .deb on Debian 13 (optional Qt6 and SVG tools), or use the supplied portable installer if a Puppy-style system already has the required runtime libraries but does not register them with dpkg. The EWMH viewport and XFCE integration were tested using simulated desktop commands; real Fusilli and Qt6 GUI verification remain outstanding. This is intentionally labeled RC1.
