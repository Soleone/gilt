#!/usr/bin/env bash
# Regenerates the screenshots that need a browser: screenshots/vscode.webp (the extension in
# OpenVSCode Server) and screenshots/tweakcn.webp (the published tweakcn theme page).
# Needs Docker, agent-browser, zip and FFmpeg on the PATH.
set -euo pipefail
root=$(cd "$(dirname "$0")/../.." && pwd)
port=3999
# Its own browser session, so the user's other agent-browser sessions are left alone.
export AGENT_BROWSER_SESSION=gilt-screenshots AGENT_BROWSER_COLOR_SCHEME=dark
work=$(mktemp -d)
trap 'docker rm -f gilt-vscode >/dev/null 2>&1; agent-browser close >/dev/null 2>&1 || true; rm -rf "$work"' EXIT

ab() { agent-browser "$@" >/dev/null; }
palette() { ab press F1; ab wait 400; ab keyboard type "$1"; ab wait 600; ab press Enter; ab wait 800; }
save() {
  # agent-browser can only write inside the repo, not to the temp dir.
  agent-browser screenshot "$root/screenshots/$1.png" >/dev/null
  ffmpeg -loglevel error -y -i "$root/screenshots/$1.png" -quality 90 "$root/screenshots/$1.webp"
  mv "$root/screenshots/$1.png" "$work/"
  echo "$1"
}

# A .vsix is a zip with the extension under extension/, which is all --install-extension reads.
mkdir "$work/extension" && cp -r "$root/apps/vscode/." "$work/extension/"
(cd "$work" && zip -qr gilt.vsix extension)

docker run -d --name gilt-vscode -p "127.0.0.1:$port:3000" -v "$root/samples:/home/workspace/samples:ro" \
  gitpod/openvscode-server:1.105.1 --without-connection-token >/dev/null
docker cp "$work/gilt.vsix" gilt-vscode:/tmp/gilt.vsix
docker exec gilt-vscode /home/.openvscode-server/bin/openvscode-server --install-extension /tmp/gilt.vsix >/dev/null

ab set viewport 1400 800
ab open "http://127.0.0.1:$port/?folder=/home/workspace/samples"
ab wait ".monaco-workbench"
ab wait 3000
ab press Enter # trust the folder
ab wait 1500
ab press Control+k && ab press Control+t # Preferences: Color Theme
ab wait 1000; ab keyboard type Gilt; ab wait 600; ab press Enter; ab wait 1000
palette "View: Close All Editors"
palette "View: Close Secondary Side Bar"
ab press Control+p; ab wait 500; ab keyboard type gild.go; ab wait 800; ab press Enter
ab wait 2500
palette "Notifications: Clear All Notifications"
save vscode

ab open https://tweakcn.com/themes/cmutkrptf000004i93eajenbn
ab wait 5000
save tweakcn
