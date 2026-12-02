#!/bin/sh
# Starts the Thndr Radar server (if not already running) and opens it as a desktop window.
# The server keeps running after the window closes so alerts keep coming.
# Stop it with: ./start.sh --stop
cd "$(dirname "$0")"
export THNDR_BIN="$PWD/vendor/thndr-mcp/dist/thndr.js"
NODE="${NODE:-$(command -v node || echo /usr/local/bin/node)}"  # the macOS app sets NODE (Finder has no shell PATH)
if [ "$1" = "--stop" ]; then
  if command -v lsof >/dev/null; then PID="$(lsof -ti tcp:7777 -sTCP:LISTEN)"
  else PID="$(ss -ltnp 'sport = :7777' | grep -o 'pid=[0-9]*' | cut -d= -f2)"; fi
  [ -n "$PID" ] && kill $PID && echo "Stopped."
  exit 0
fi
if ! curl -sf http://127.0.0.1:7777/api/state >/dev/null; then
  nohup "$NODE" "$PWD/app.mjs" >> app.log 2>&1 &
  sleep 1
fi
BROWSER="$(command -v google-chrome || command -v chromium || command -v chromium-browser)"
for b in "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" "/Applications/Chromium.app/Contents/MacOS/Chromium" "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge"; do
  [ -z "$BROWSER" ] && [ -x "$b" ] && BROWSER="$b"
done
if [ -n "$BROWSER" ]; then
  # Own Chrome profile = own process, so the window gets class ThndrRadar (own dock icon) even if Chrome is already open.
  exec "$BROWSER" --app=http://127.0.0.1:7777 --class=ThndrRadar --user-data-dir="${XDG_CONFIG_HOME:-$HOME/.config}/thndr-radar/chrome" --no-first-run --no-default-browser-check --window-size=1440,860
elif [ "$(uname)" = Darwin ]; then
  open http://127.0.0.1:7777
else
  xdg-open http://127.0.0.1:7777
fi
