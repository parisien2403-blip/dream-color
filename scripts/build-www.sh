#!/usr/bin/env bash
# Prépare le dossier www/ embarqué dans l'application Android.
set -e
cd "$(dirname "$0")/.."
rm -rf www && mkdir -p www
cp index.html confidentialite.html manifest.webmanifest www/
cp -r img audio icons fonts lib www/
echo "www prêt : $(du -sh www | cut -f1)"
