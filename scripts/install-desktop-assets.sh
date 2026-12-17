#!/bin/sh
# Install desktop launchers and matching icons into a prefix or package root.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
destination="${DESTDIR:-}${PREFIX:-/usr/local}"
install -Dm644 "$root/data/icons/se.danielnylander.socialaberattelser.svg" "$destination/share/icons/hicolor/scalable/apps/se.danielnylander.socialaberattelser.svg"
install -Dm644 "$root/data/icons/socialaberattelser.svg" "$destination/share/icons/hicolor/scalable/apps/socialaberattelser.svg"
install -Dm644 "$root/data/socialaberattelser.desktop" "$destination/share/applications/socialaberattelser.desktop"
install -Dm644 "$root/data/se.danielnylander.socialaberattelser.desktop" "$destination/share/applications/se.danielnylander.socialaberattelser.desktop"
