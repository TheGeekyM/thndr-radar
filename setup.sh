#!/bin/sh
# One-time setup: builds the unofficial Thndr CLI (github.com/armaaar/thndr-mcp) into vendor/
# and adds "Thndr Radar" to your app menu (Linux desktops).
set -e
cd "$(dirname "$0")"
command -v node >/dev/null || { echo "Node.js 20+ is required"; exit 1; }
if [ ! -f vendor/thndr-mcp/dist/thndr.js ]; then
  git clone --depth 1 https://github.com/armaaar/thndr-mcp vendor/thndr-mcp
  (cd vendor/thndr-mcp && npm ci --include=dev --no-audit --no-fund && npm run build)
fi
chmod +x start.sh vendor/thndr-mcp/dist/thndr.js
if [ -d "$HOME/.local/share/applications" ]; then
  cat > "$HOME/.local/share/applications/thndr-radar.desktop" <<DESK
[Desktop Entry]
Type=Application
Name=Thndr Radar
Comment=RSI, trade plans and buy/sell alerts for EGX stocks
Exec=$PWD/start.sh
Icon=$PWD/packaging/icon-256.png
Terminal=false
Categories=Finance;Office;
StartupWMClass=ThndrRadar
DESK
  echo "Added 'Thndr Radar' to your app menu."
fi
if [ "$(uname)" = Darwin ]; then
  # macOS: a tiny .app in ~/Applications (Launchpad, Spotlight, Dock) that runs start.sh with this node.
  APPDIR="$HOME/Applications/Thndr Radar.app/Contents"
  mkdir -p "$APPDIR/MacOS" "$APPDIR/Resources"
  sips -s format icns packaging/icon-256.png --out "$APPDIR/Resources/icon.icns" >/dev/null
  cat > "$APPDIR/MacOS/thndr-radar" <<APP
#!/bin/sh
NODE="$(command -v node)" exec "$PWD/start.sh"
APP
  chmod +x "$APPDIR/MacOS/thndr-radar"
  cat > "$APPDIR/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleName</key><string>Thndr Radar</string>
  <key>CFBundleIdentifier</key><string>local.thndr-radar</string>
  <key>CFBundleExecutable</key><string>thndr-radar</string>
  <key>CFBundleIconFile</key><string>icon</string>
  <key>CFBundlePackageType</key><string>APPL</string>
</dict></plist>
PLIST
  echo "Added 'Thndr Radar' to ~/Applications (open it from Launchpad or Spotlight)."
fi
node alerts.mjs --test
echo "Done. Start it with ./start.sh (or from the app menu), then click 'Log in to Thndr'."
