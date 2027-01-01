#!/bin/bash
# Non-root install for Puppy/Trixie when package dependencies exist but aren't registered in dpkg.
set -euo pipefail
if [ "$#" -ne 1 ]; then
  echo "Usage: bash $0 /path/to/pp4mnk-awp-trixie_1.0~rc1-1_all.deb" >&2
  exit 2
fi
package=$(realpath -- "$1")
command -v dpkg-deb >/dev/null || { echo 'dpkg-deb is required.' >&2; exit 1; }
[ "$(dpkg-deb -f "$package" Package)" = "pp4mnk-awp-trixie" ] || { echo 'Not the AWP Trixie package.' >&2; exit 1; }
for dep in xfconf-query xfdesktop xprop xrandr xwininfo; do
  command -v "$dep" >/dev/null || { echo "Missing command: $dep" >&2; exit 1; }
done
/usr/bin/python3 -c 'import gi; gi.require_version("Gtk","3.0"); from gi.repository import Gtk; from PIL import Image' || {
  echo 'Missing Python GTK3/Pillow libraries; install python3-gi gir1.2-gtk-3.0 python3-pil first.' >&2; exit 1;
}
dest="$HOME/.local/opt/pp4mnk-awp"
bin="$HOME/.local/bin/pp4mnk-awp"
menu="$HOME/.local/share/applications/pp4mnk-awp-portable.desktop"
for p in "$dest" "$bin" "$menu"; do
 [ ! -e "$p" ] && [ ! -L "$p" ] || { echo "$p already exists; no files were replaced." >&2; exit 1; }
done
mkdir -p "$(dirname "$dest")" "$(dirname "$bin")" "$(dirname "$menu")"
stage=$(mktemp -d "$(dirname "$dest")/.awp-install.XXXXXX")
trap 'rm -rf -- "$stage"' EXIT
dpkg-deb -x "$package" "$stage"
mv -- "$stage/usr/share/pp4mnk-awp" "$dest"
# Generated launcher resolves paths with shell quoting.
{
  echo '#!/bin/bash'
  printf 'export AWP_LAUNCHER=%q\n' "$bin"
  echo 'export PATH="/usr/bin:/bin:$PATH"'
  printf 'exec /usr/bin/python3 %q "$@"\n' "$dest/bootstrap.py"
} > "$bin"
chmod +x "$bin"
BIN="$bin" MENU="$menu" /usr/bin/python3 - <<'PY'
import os
from pathlib import Path
p=os.environ['BIN'].replace('\\','\\\\').replace('"','\\"').replace('%','%%')
Path(os.environ['MENU']).write_text(f'[Desktop Entry]\nType=Application\nName=AWP Trixie – Desktop Alchemy (portable)\nExec="{p}"\nIcon=preferences-desktop-wallpaper\nTerminal=false\nCategories=Settings;DesktopSettings;Utility;\n')
PY
echo "Installed without modifying system files. Run: $bin"
echo 'Optional original Qt6 tools: python3-pyqt6, librsvg2-bin, imagemagick, rsync, bc, libnotify-bin.'
