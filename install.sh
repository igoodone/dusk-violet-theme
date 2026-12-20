#!/bin/sh
# Dusk Violet one-click installer for OpenChamber (OpenChamber Web 2.11.x).
# Installs:
#   1. Two native themes (Dusk Violet dark / Dusk Violet Light) into themes dir.
#   2. Full layout stylesheet (AI bubble, left-aligned square user bubble,
#      compact spacing, 44px header, 121px composer, 44x44 composer buttons)
#      by adding it to the installed @openchamber/web dist and linking it in index.html.
#
# Usage:
#   sh install.sh                       # from a cloned repo / extracted release
#   curl -fsSL <raw-url>/install.sh | sh
# Optional env:
#   OPENCHAMBER_CONFIG_DIR=/path/to/.config/openchamber
#   OPENCHAMBER_WEB_DIR=/path/to/node_modules/@openchamber/web   (auto-detected if unset)
#   OPENCHAMBER_PORT=3000
#   DUSK_VIOLET_REPO=owner/repo  DUSK_VIOLET_REF=main
set -eu

REPO="${DUSK_VIOLET_REPO:-igoodone/dusk-violet-theme}"
REF="${DUSK_VIOLET_REF:-main}"
CONFIG_DIR="${OPENCHAMBER_CONFIG_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/openchamber}"
THEMES_DIR="$CONFIG_DIR/themes"
VERSION="1.0.2"

SCRIPT_DIR=""
if [ -f "$0" ] && [ "$0" != "sh" ] && [ "$0" != "bash" ] && [ -d "$(dirname "$0")/src" ]; then
  SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
fi

TMP_DIR=""
if [ -n "$SCRIPT_DIR" ]; then
  SRC_DIR="$SCRIPT_DIR/src"
  CSS_SRC="$SCRIPT_DIR/styles.css"
else
  TMP_DIR="$(mktemp -d)"
  trap 'rm -rf "$TMP_DIR"' EXIT INT TERM
  SRC_DIR="$TMP_DIR"
  CSS_SRC="$TMP_DIR/dusk-violet.css"
  echo "Downloading Dusk Violet theme files from github.com/$REPO ($REF)..."
  for name in dusk-violet-dark dusk-violet-light; do
    curl -fsSL "https://raw.githubusercontent.com/$REPO/$REF/src/$name.json" -o "$TMP_DIR/$name.json"
  done
  curl -fsSL "https://raw.githubusercontent.com/$REPO/$REF/styles.css" -o "$CSS_SRC"
fi

# ---------- 1. Native theme JSONs ----------
mkdir -p "$THEMES_DIR"
for name in dusk-violet-dark dusk-violet-light; do
  cp "$SRC_DIR/$name.json" "$THEMES_DIR/$name.json.tmp"
  chmod 600 "$THEMES_DIR/$name.json.tmp"
  mv "$THEMES_DIR/$name.json.tmp" "$THEMES_DIR/$name.json"
  echo "Installed $name -> $THEMES_DIR/$name.json"
done

# ---------- 2. Full stylesheet via @openchamber/web dist ----------
find_web_dir() {
  if [ -n "${OPENCHAMBER_WEB_DIR:-}" ] && [ -f "$OPENCHAMBER_WEB_DIR/dist/index.html" ]; then
    echo "$OPENCHAMBER_WEB_DIR"; return 0
  fi
  if command -v openchamber >/dev/null 2>&1; then
    bin="$(command -v openchamber)"
    real="$(readlink -f "$bin" 2>/dev/null || true)"
    for d in "$bin" "$real"; do
      dir="$(dirname "$d")"
      while [ "$dir" != "/" ] && [ -n "$dir" ]; do
        if [ -f "$dir/dist/index.html" ] && [ -f "$dir/package.json" ]; then
          echo "$dir"; return 0
        fi
        dir="$(dirname "$dir")"
      done
    done
  fi
  if command -v npm >/dev/null 2>&1; then
    root="$(npm root -g 2>/dev/null || true)"
    if [ -n "$root" ] && [ -f "$root/@openchamber/web/dist/index.html" ]; then
      echo "$root/@openchamber/web"; return 0
    fi
  fi
  for cand in \
    /usr/local/lib/node_modules/@openchamber/web \
    /usr/lib/node_modules/@openchamber/web \
    "$HOME"/.nvm/versions/node/*/lib/node_modules/@openchamber/web \
    "$HOME"/.local/share/openchamber/web \
    /opt/homebrew/lib/node_modules/@openchamber/web; do
    if [ -f "$cand/dist/index.html" ]; then echo "$cand"; return 0; fi
  done
  return 1
}

WEB_DIR="$(find_web_dir || true)"
if [ -z "$WEB_DIR" ]; then
  echo "WARN: @openchamber/web not found. Theme colors were installed, but the layout stylesheet was skipped." >&2
  echo "      Run again with OPENCHAMBER_WEB_DIR=/path/to/node_modules/@openchamber/web" >&2
  exit 0
fi

DIST="$WEB_DIR/dist"
echo "Found OpenChamber web at: $WEB_DIR"
cp "$CSS_SRC" "$DIST/dusk-violet.css"
echo "Installed stylesheet -> $DIST/dusk-violet.css"

if command -v node >/dev/null 2>&1; then
  node - "$DIST/index.html" "$VERSION" <<'NODE'
const fs = require('fs');
const file = process.argv[2];
const version = process.argv[3];
let html = fs.readFileSync(file, 'utf8');
const link = `<link rel="stylesheet" href="/dusk-violet.css?v=${version}" data-dusk-violet="true" />`;
html = html.replace(/\n?\s*<!-- dusk-violet:start -->[\s\S]*?<!-- dusk-violet:end -->/g, '');
html = html.replace(/\n?\s*<link[^>]*data-dusk-violet="true"[^>]*>/g, '');
if (!html.includes('</head>')) {
  console.error('WARN: </head> not found in index.html; stylesheet not linked.');
  process.exit(2);
}
html = html.replace('</head>', `  <!-- dusk-violet:start -->\n    ${link}\n    <!-- dusk-violet:end -->\n  </head>`);
fs.writeFileSync(file, html);
NODE
  echo "Linked stylesheet in $DIST/index.html"
else
  echo "WARN: node not found; link the stylesheet manually in $DIST/index.html before </head>:" >&2
  echo "      <link rel=\"stylesheet\" href=\"/dusk-violet.css?v=$VERSION\" />" >&2
fi

# ---------- 3. Status ----------
PORT="${OPENCHAMBER_PORT:-3000}"
if curl -fsS "http://127.0.0.1:$PORT/health" >/dev/null 2>&1; then
  echo "OpenChamber is running on port $PORT. Refresh the browser (hard refresh if cached) to see the theme."
else
  echo "OpenChamber is not running on port $PORT yet. Start it, then pick the theme in Settings -> Appearance."
fi

echo "Done. Choose \"Dusk Violet\" (dark) or \"Dusk Violet Light\" (light) in Settings -> Appearance."
