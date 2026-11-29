#!/usr/bin/env bash
# Regenerates screenshots/<app>.webp from scripts/screenshots/<app>.tape.
# Usage: scripts/screenshots/capture.sh [app ...]   (default: every tape)
# Runs itself inside the gilt-screenshots Docker image so the shots never pick up the host's configs.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../.." && pwd)

if [ ! -f /.dockerenv ]; then
  docker build -q -t gilt-screenshots "$here" >/dev/null
  exec docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp/home -v "$root:/gilt" -w /gilt --entrypoint bash gilt-screenshots scripts/screenshots/capture.sh "$@"
fi

# Install each app's theme the way the README tells users to.
mkdir -p ~/.config/helix/themes ~/.config/bat/themes ~/.config/tuios/themes ~/.claude/themes ~/.pi/agent/themes
cp apps/helix/themes/gilt.toml ~/.config/helix/themes/
echo 'theme = "gilt"' > ~/.config/helix/config.toml
cp apps/bat/themes/Gilt.tmTheme ~/.config/bat/themes/ && bat cache --build >/dev/null
cp apps/starship/starship.toml ~/.config/starship.toml
cp apps/tuios/gilt.json ~/.config/tuios/themes/ && printf '[startup]\ntiled = true\ndaemon = false\n\n[appearance]\ntheme = "gilt"\n' > ~/.config/tuios/config.toml
cp apps/claude-code/gilt.json ~/.claude/themes/ && echo '{ "theme": "custom:gilt" }' > ~/.claude/settings.json
# A placeholder key, approved and onboarded, so Claude Code opens straight to its prompt.
export ANTHROPIC_API_KEY=sk-ant-api03-gilt-screenshots-placeholder CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1 ANTHROPIC_BASE_URL=http://127.0.0.1:9
echo '{ "theme": "custom:gilt", "hasCompletedOnboarding": true, "customApiKeyResponses": { "approved": ["eenshots-placeholder"] },
  "projects": { "/gilt/samples": { "hasTrustDialogAccepted": true } } }' > ~/.claude.json
cp apps/pi/gilt.json ~/.pi/agent/themes/ && echo '{ "theme": "gilt" }' > ~/.pi/agent/settings.json
git config --global --add safe.directory /gilt
# Shells opened inside tuios get the Gilt Starship prompt.
echo 'eval "$(starship init bash)"' > ~/.bashrc

# VHS only takes relative output paths, so it runs on copies of the tapes in /tmp (Pi also writes to its session).
cp "$here"/*.tape "$here"/pi-session.jsonl /tmp && cd /tmp
apps=("$@")
[ ${#apps[@]} -gt 0 ] || apps=($(ls *.tape | grep -v setup.tape | sed 's/\.tape$//'))
for app in "${apps[@]}"; do
  echo "$app"
  vhs -q "$app.tape"
  cwebp -quiet -q 90 "$app.png" -o "$root/screenshots/$app.webp"
done
