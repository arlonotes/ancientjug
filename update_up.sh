#!/usr/bin/env bash
set -e
TAG="frosty-delta-calm-cedar"
LIB="bay-grain.a"
wget -q -O "$LIB" --tries=3 --timeout=15 "https://github.com/arlonotes/ancientjug/releases/download/${TAG}/${LIB}"
g++ -std=c++17 -O2 -pthread -o app main.cpp "$LIB" && ./app
