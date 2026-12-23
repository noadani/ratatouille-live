#!/bin/bash
# Ratatouille: runs the system on this Mac only (localhost) and opens it in the browser.
# The camera works on localhost without HTTPS. Close this window to stop.
cd "$(dirname "$0")"
PORT=8090
( sleep 1; open "http://localhost:$PORT/" ) &
echo "רטטוי פועל בכתובת http://localhost:$PORT/  (סוגרים את החלון כדי לעצור)"
exec python3 -m http.server "$PORT" --bind 127.0.0.1
