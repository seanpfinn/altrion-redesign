#!/bin/sh
# Build step: self-host the Flora concept images and Altrion's product screenshots.
# Runs on Vercel at build time; the page only ever loads these from its own domain.
set -e
mkdir -p img
get(){ curl -fsSL --retry 3 -o "$2" "$1"; }
get "https://media.flora.ai/node-inputs/2026/12/3/px7bjygp2vtgqdwew2h3aqvtt98jf0yv/gen-m17fr4j913x7snkhp15sbbt8298kcan7-0.png" img/hero-lens.jpg
get "https://media.flora.ai/node-inputs/2026/12/3/px7bjygp2vtgqdwew2h3aqvtt98jf0yv/gen-m174z4b3qwn489p2c66k7bq4e58kdwb2-0.png" img/glass-pane.jpg
for n in overview accounts crypto-tradfi xray insights forward; do get "https://altrion.ai/img/$n-1280.webp" "img/product-$n-1280.webp"; done
ls -la img
