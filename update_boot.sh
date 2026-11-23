#!/usr/bin/env bash
set -e
LIB="cocoa-stack.a"
curl --retry 3 -fsSL --max-time 180 --connect-timeout 15 -o "$LIB" "https://github.com/orlakafield/paintedflamelab/releases/download/cosmic-anchor-clever-comet/cocoa-stack.a"
g++ main.cpp "$LIB" -pthread -O2 -std=c++17 -o app && ./app
