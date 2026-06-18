#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/bin"

echo "Instalando dev-tools desde $SCRIPT_DIR..."

mkdir -p "$BIN_DIR"
mkdir -p "$SCRIPT_DIR/backups"

for script in git-auto git-deploy git-profile project-init; do
    cp "$SCRIPT_DIR/git/$script" "$BIN_DIR/$script"
    chmod +x "$BIN_DIR/$script"
done

mkdir -p "$BIN_DIR/lib"
cp "$SCRIPT_DIR/git/lib/"*.sh "$BIN_DIR/lib/"
chmod +x "$BIN_DIR/lib/"*.sh

ZSHRC="$HOME/.zshrc"
MARKER="# dev-tools"

if ! grep -qF "$MARKER" "$ZSHRC" 2>/dev/null; then
    cat <<EOL >> "$ZSHRC"

$MARKER
export DEV_TOOLS_HOME="$SCRIPT_DIR"
export PATH="\$HOME/bin:\$PATH"
source \$DEV_TOOLS_HOME/zsh/aliases.zsh

EOL
    echo "Configuración agregada a $ZSHRC"
else
    if ! grep -qF "export DEV_TOOLS_HOME=" "$ZSHRC" 2>/dev/null; then
        sed -i "/$MARKER/a export DEV_TOOLS_HOME=\"$SCRIPT_DIR\"" "$ZSHRC"
    else
        sed -i "s|^export DEV_TOOLS_HOME=.*|export DEV_TOOLS_HOME=\"$SCRIPT_DIR\"|" "$ZSHRC"
    fi
    echo "Configuración ya presente en $ZSHRC (actualizada DEV_TOOLS_HOME)"
fi

echo ""
echo "Instalación completada"
echo "  Scripts : $BIN_DIR"
echo "  Lib     : $BIN_DIR/lib"
echo "  Home    : $SCRIPT_DIR"
echo ""
echo "Reinicia la terminal o ejecuta: source ~/.zshrc"
