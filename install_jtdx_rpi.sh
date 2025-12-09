#!/bin/bash
# install_jtdx_rpi.sh
# Használat: sudo ./install_jtdx_rpi.sh <felhasználó>

if [ "$EUID" -ne 0 ]; then
  echo "Kérlek, futtasd root-ként (sudo)." 
  exit 1
fi

if [ -z "$1" ]; then
  echo "Használat: sudo $0 <felhasználó>"
  exit 1
fi

USER_NAME="$1"
USER_HOME=$(eval echo "~$USER_NAME")

echo "Telepítés a $USER_NAME felhasználó számára..."

# Kibontás
tar -xzvf jtdx-rpi.tar.gz -C /

# Ellenőrzés
echo "Futtatható fájlok telepítve:"
ls -l /usr/local/bin/jtdx*

echo "Adatfájlok telepítve:"
ls -l /usr/local/share/jtdx

# Dialout csoport hozzáadása a felhasználóhoz (USB CAT jogosultság)
usermod -a -G dialout "$USER_NAME"
echo "$USER_NAME hozzáadva a dialout csoporthoz."

# GUI indító létrehozása
DESKTOP_FILE="$USER_HOME/.local/share/applications/jtdx.desktop"
mkdir -p "$(dirname "$DESKTOP_FILE")"

cat << EOF > "$DESKTOP_FILE"
[Desktop Entry]
Type=Application
Name=JTDX
Comment=Digital Mode Ham Radio Software
Exec=/usr/local/bin/jtdx
Icon=/usr/share/icons/hicolor/48x48/apps/jtdx.png
Terminal=false
Categories=Education;HamRadio;
EOF

chown "$USER_NAME":"$USER_NAME" "$DESKTOP_FILE"

echo "GUI indító létrehozva a $DESKTOP_FILE helyen."
echo "Telepítés kész. Lépj ki és vissza a $USER_NAME felhasználóval, hogy a dialout csoport érvényesüljön."

