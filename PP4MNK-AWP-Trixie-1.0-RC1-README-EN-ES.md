# AWP Desktop Alchemy — PP4MNK Trixie Edition 1.0 RC1

**Automated wallpapers, independent desktop profiles and visual customization for Trixie64 XFCE Fusilli.**

**Version:** 1.0 RC1 · **Release:** 1 January 2027 · **Platform:** Debian 13 (Trixie), Puppy-style systems, XFCE/X11

[English](#english) | [Español](#español)

---

## English

### Overview

AWP Desktop Alchemy — PP4MNK Trixie Edition is an independent adaptation of the original **AWP Automated Wallpaper** project by Otto Wedel Scriba (wedel-tech-art), designed specifically for Trixie64 XFCE Fusilli and lightweight Debian 13 desktops.

The goal is to make the power of AWP available on a lightweight XFCE desktop while preserving the original application's tools and the user's existing desktop configuration. A new GTK3 control center integrates wallpaper management, per-workspace profiles, optional themes and rotation without replacing XFCE or the Fusilli window manager.

**One cube. Multiple desktops. Endless possibilities.**

### Key features

- Separate wallpaper folders and profiles for individual workspaces or detectable 3D cube faces.
- Manual, sequential and random wallpaper selection, with automatic rotation and configurable intervals from 5 seconds.
- Sorting by name or date, image previews, and XFCE scaling options.
- Multiple presets for different activities: work, development, multimedia or personal use.
- X11/EWMH workspace and viewport detection, plus XRandR monitor detection; the selected wallpaper can be applied to multiple outputs.
- Optional GTK, icon and cursor themes for each workspace; XFWM themes are applied only when XFWM4 is actually detected.
- Original AWP wallpaper generation, templates and color customization with optional dependencies.
- Original Qt6 tools retained: Wini, Baker, Bath, DAB and Launcher.
- Lightweight GTK3 control center and two operating modes: **Light** (workspace changes only) and **Full** (workspace changes plus timed rotation).
- RAM-based runtime state, XDG autostart, diagnostics, and manual restoration of saved XFCE settings.
- No need for systemd, GVFS or UDisks2. No replacement of xfdesktop, Fusilli or Rotini.

### Requirements

Debian 13 / Trixie64, XFCE with an X11 session, Python 3, PyGObject GTK3, Pillow, xfconf, xfdesktop and the X11 tools xprop, xwininfo and xrandr. The Qt6 utilities and advanced rendering require additional packages.

### Installation

Download the DEB package. In a terminal opened in the download directory:

```bash
apt install --no-install-recommends ./pp4mnk-awp-trixie_1.0~rc1-1_all.deb
```

On standard Debian, run with `sudo` if necessary. On Puppy/Trixie64 running as root, `sudo` is not required. The package can also be installed using a compatible graphical package manager.

For the original Qt6 tools and advanced wallpaper generation:

```bash
apt install python3-pyqt6 librsvg2-bin imagemagick rsync bc libnotify-bin
```

If a Puppy-style system already has the required runtime libraries but dpkg does not recognize them, use the alternative portable installer instead of the DEB installation:

```bash
bash PP4MNK-AWP-Trixie-Portable-Install.sh ./pp4mnk-awp-trixie_1.0~rc1-1_all.deb
~/.local/bin/pp4mnk-awp
```

The portable installer installs under `~/.local` without changing the dpkg database or replacing system files. It still requires the actual runtime dependencies. Do not install both variants simultaneously.

### Getting started

1. Open AWP Trixie from the XFCE settings menu or run `pp4mnk-awp` (portable: `~/.local/bin/pp4mnk-awp`).
2. A demo preset is prepared automatically, with two sample images per detected desktop.
3. Choose a desktop or cube face, its wallpaper directory, order, scale and rotation interval. Click **Save face** before selecting the next face.
4. Enable **Auto-rotate** if desired, then select **Apply & start** to activate your preset.
5. Use **Previous**, **Next**, **Stop** and **Restore desktop** as needed. Restore stops AWP, disables its autostart and restores the settings captured by AWP.

### Command-line control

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

AppStarter entry (use the absolute launcher path for the portable version):

```text
AWP Trixie|preferences-desktop-wallpaper|pp4mnk-awp
```

### Important information and RC1 status

- User presets are stored in `~/awp` (usually `/root/awp` on Puppy). An existing, unmarked AWP directory is not overwritten; stop any old instance and back up or rename it before starting this port.
- The X11 backend depends on the window manager publishing usable EWMH desktop/viewport information. If neither changes when rotating the cube, individual faces cannot be distinguished by this backend. Multiple outputs use the same selected wallpaper; independent per-monitor images and video wallpapers are not advertised.
- Original Qt6/KDE palettes are generated in RAM; global Qt configuration is not changed automatically. Theme integration may require manual setup.
- **RC1 test status:** Python/shell checks, actual raster generation, simulated XFCE desktop and dual-output commands, rotation, restoration, DEB extraction and portable installation passed. A live XFCE/Fusilli graphical session, physical display behavior, full theme baking and Qt6 GUIs have not yet been verified. Start with wallpapers before enabling theme switching.

Before uninstalling, run `pp4mnk-awp restore`, then remove the DEB with `apt remove pp4mnk-awp-trixie`. For the portable edition, use its launcher to restore settings before removing its files under `~/.local`. Presets in `~/awp` are retained; installed assets may need reinstalling to make their links work again.

---

## Español

### Presentación

AWP Desktop Alchemy — PP4MNK Trixie Edition es una adaptación independiente del proyecto original **AWP Automated Wallpaper** de Otto Wedel Scriba (wedel-tech-art), desarrollada específicamente para Trixie64 XFCE Fusilli y otros escritorios ligeros basados en Debian 13.

Su objetivo es aprovechar las posibilidades de AWP en un escritorio XFCE ligero, conservando las herramientas originales y respetando la configuración del usuario. Incorpora un centro de control GTK3 que integra la gestión de fondos, perfiles por escritorio, temas opcionales y rotación automática sin sustituir XFCE ni el gestor de ventanas Fusilli.

**Un cubo. Múltiples escritorios. Innumerables posibilidades.**

### Características principales

- Carpetas de fondos y perfiles independientes para cada escritorio virtual o cara del cubo 3D que pueda detectarse.
- Selección manual, secuencial y aleatoria de imágenes, rotación automática e intervalos configurables desde 5 segundos.
- Ordenación por nombre o fecha, previsualización y opciones de escala de XFCE.
- Múltiples perfiles para diferentes actividades: trabajo, desarrollo, multimedia o uso personal.
- Detección X11/EWMH de escritorios y viewports, así como de monitores mediante XRandR; permite aplicar el fondo seleccionado a varias salidas.
- Temas GTK, iconos y cursores opcionales por escritorio; los temas XFWM solo se aplican si se detecta realmente XFWM4.
- Generación de fondos, plantillas y personalización de colores del AWP original con dependencias opcionales.
- Conservación de las herramientas Qt6 originales: Wini, Baker, Bath, DAB y Launcher.
- Centro de control ligero GTK3 y dos modos: **Light** (solo cambio de escritorio) y **Full** (cambio de escritorio y rotación temporal).
- Estado temporal en RAM, autoarranque XDG, diagnóstico y restauración manual de los ajustes XFCE guardados.
- Sin necesidad de systemd, GVFS ni UDisks2. No sustituye xfdesktop, Fusilli ni Rotini.

### Requisitos

Debian 13 / Trixie64, XFCE en sesión X11, Python 3, PyGObject GTK3, Pillow, xfconf, xfdesktop y las utilidades X11 xprop, xwininfo y xrandr. Las utilidades Qt6 y la generación avanzada requieren paquetes adicionales.

### Instalación

Descarga el paquete DEB y, desde una terminal situada en el directorio de descargas, ejecuta:

```bash
apt install --no-install-recommends ./pp4mnk-awp-trixie_1.0~rc1-1_all.deb
```

En Debian convencional utiliza `sudo` si es necesario. En Puppy/Trixie64 ejecutado como root no hace falta. También puedes utilizar un gestor gráfico de paquetes compatible.

Para disponer de las utilidades Qt6 originales y la generación avanzada de fondos:

```bash
apt install python3-pyqt6 librsvg2-bin imagemagick rsync bc libnotify-bin
```

Si tu sistema Puppy ya cuenta con las bibliotecas necesarias, pero dpkg no las reconoce, puedes utilizar el instalador portátil como alternativa:

```bash
bash PP4MNK-AWP-Trixie-Portable-Install.sh ./pp4mnk-awp-trixie_1.0~rc1-1_all.deb
~/.local/bin/pp4mnk-awp
```

La variante portátil se instala bajo `~/.local`, sin modificar la base de datos de dpkg ni sustituir archivos del sistema. Sigue necesitando las dependencias reales. No instales ambas variantes simultáneamente.

### Primeros pasos

1. Abre AWP Trixie desde el menú de configuración XFCE o mediante `pp4mnk-awp` (portátil: `~/.local/bin/pp4mnk-awp`).
2. Se prepara automáticamente un perfil de demostración con dos imágenes por escritorio detectado.
3. Selecciona un escritorio o cara del cubo, su carpeta de fondos, orden, escala e intervalo. Pulsa **Save face** antes de seleccionar otra cara.
4. Activa **Auto-rotate** si lo deseas y pulsa **Apply & start** para aplicar tu perfil.
5. Utiliza **Previous**, **Next**, **Stop** y **Restore desktop** según necesites. La restauración detiene AWP, desactiva su autoarranque y recupera los ajustes capturados por el programa.

### Control desde la terminal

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

Acceso para AppStarter (usa la ruta absoluta del lanzador si utilizas la variante portátil):

```text
AWP Trixie|preferences-desktop-wallpaper|pp4mnk-awp
```

### Información importante y estado de la RC1

- Los perfiles se guardan en `~/awp` (normalmente `/root/awp` en Puppy). No se sobrescribe un directorio AWP previo sin el marcador correspondiente; detén cualquier instancia antigua y conserva o renombra ese directorio antes de iniciar la adaptación.
- El backend X11 depende de que el gestor de ventanas publique información EWMH útil. Si al girar el cubo no cambia ni el escritorio ni el viewport, no podrá distinguir sus caras. Varias salidas reciben el mismo fondo seleccionado; no se anuncia compatibilidad con fondos independientes por monitor ni fondos de vídeo.
- Las paletas Qt6/KDE originales se generan en RAM; no se modifica automáticamente la configuración global de Qt. La integración de temas puede requerir configuración manual.
- **Pruebas RC1:** se superaron las comprobaciones Python/shell, la generación raster real, los comandos simulados de XFCE y dos monitores, la rotación, la restauración, la extracción del DEB y la instalación portátil. Todavía no se ha verificado una sesión gráfica real XFCE/Fusilli, el comportamiento físico de los monitores, la generación completa de temas ni las interfaces Qt6. Se recomienda comenzar probando los fondos antes de activar el cambio de temas.

Antes de desinstalar, ejecuta `pp4mnk-awp restore` y elimina el paquete mediante `apt remove pp4mnk-awp-trixie`. En la edición portátil, restaura los ajustes desde su lanzador antes de retirar sus archivos en `~/.local`. Se conservan los perfiles en `~/awp`; puede ser necesario reinstalar los recursos para recuperar los enlaces a las plantillas.

---

## Credits / Créditos

- **Original project / Proyecto original:** [AWP Automated Wallpaper — Otto Wedel Scriba (wedel-tech-art)](https://github.com/wedel-tech-art/awp-automated-wallpaper)
- **Upstream revision / Revisión original:** `939ae1d22cfa42c5776d63e746bff53db13edf7a`
- **Trixie64 adaptation / Adaptación para Trixie64 XFCE Fusilli:** PP4MNK.
- **Project website / Web del proyecto Trixie64:** https://puppyxfcefusilli.wordpress.com/

The original software is distributed under the MIT license. Third-party themes, icons and other assets retain their respective licenses. See the upstream README and the license files included with the package. This is an independent compatibility port, not an official upstream release.

El software original se distribuye bajo licencia MIT. Los temas, iconos y demás recursos de terceros conservan sus licencias correspondientes. Consulta el README original y los archivos de licencia incluidos en el paquete. Esta es una adaptación independiente, no una publicación oficial del proyecto original.

**PP4MNK — Lightweight Linux. Powerful features. Endless possibilities.**
