#!/bin/sh
# radio.sh — serve this folder on localhost and open the radio in the browser
# (serve.py is a tiny server with seeking support for local audio files)
cd "$(dirname "$(readlink -f "$0")")" || exit 1
python serve.py 8001 &
srv=$!
trap 'kill "$srv" 2>/dev/null' EXIT INT TERM
sleep 0.5
xdg-open "http://localhost:8001/"
echo "Radio running at http://localhost:8001/ — press Enter to stop."
read -r _
