#!/bin/sh
set -e

githubusr=ohnahmate
repo=Dokr
app=Dokr

URL="https://github.com/$githubusr/$repo/releases/latest/download/$app.zip"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

if [ -w /Applications ]; then
  DEST="/Applications"
else
  DEST="$HOME/Applications"
  mkdir -p "$DEST"
fi

curl -fsSL "$URL" -o "$TMP/$app.zip"
rm -rf "$DEST/$app.app"
unzip -qo "$TMP/$app.zip" -d "$DEST"
open "$DEST/$app.app"
echo "Installed to $DEST"
