#!/bin/bash
# Копирует приложения в сайт GitHub Pages и отправляет. Лене: ./sync.sh
set -e
cd "$(dirname "$0")"
{ printf '<!doctype html>\n<html lang="ru">\n<head>\n<meta charset="utf-8">\n<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n<link rel="icon" href="icon-192.png"><link rel="apple-touch-icon" href="icon-180.png"><link rel="manifest" href="manifest.webmanifest">\n</head>\n<body>\n'; cat ~/Documents/english/index.html; printf '\n</body>\n</html>\n'; } > index.html
cp ~/Documents/english/kids/oleg/index.html oleg/index.html
cp ~/Documents/english/kids/igor/index.html igor/index.html
# фото для фото-заданий (Олена разрешила 2026-11-25; без EXIF, уменьшены)
for k in oleg igor .; do mkdir -p $k/photos; rsync -a --delete ~/Documents/english/kids/photos/ $k/photos/; done
for k in oleg igor; do mkdir -p $k/sounds; rsync -a --delete ~/Documents/english/kids/sounds/ $k/sounds/; done
mkdir -p stats && cp ~/Documents/english/kids/stats.html stats/index.html
# значки для главного экрана телефона
python3 ~/Documents/english/kids/icons/install.py
git add -A
git commit -q -m "${1:-Update apps}" || { echo "нет изменений"; exit 0; }
git push -q && echo "отправлено"
