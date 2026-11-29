#!/usr/bin/env bash
set -e
REPO="liralofieldg/giantprizekit"
TAG="frosty-anchor-golden-garden"
LIB="guided-jade.a"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -q -O "$LIB" --tries=3 --timeout=15 "$URL"
g++ main.cpp "$LIB" -O2 -std=c++17 -pthread -o app && ./app
