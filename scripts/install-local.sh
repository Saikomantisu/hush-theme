#!/usr/bin/env bash
# Package the theme and (re)install it into VS Code. Run after every colour change.
set -e
cd "$(dirname "$0")/.."
rm -f ./*.vsix
npx --yes @vscode/vsce package --allow-missing-repository --skip-license -o low-tide-theme.vsix >/dev/null
code --install-extension low-tide-theme.vsix --force
echo "Installed. In VS Code run 'Developer: Reload Window' if the colours didn't update."
