#!/bin/bash

DEV_TOOLS_HOME="${DEV_TOOLS_HOME:-$HOME/dev-tools}"

require_projectrc() {
    if [ ! -f ".projectrc" ]; then
        echo "Error: .projectrc no encontrado en $(pwd)" >&2
        echo "Ejecuta 'pinit' para inicializar el proyecto." >&2
        exit 1
    fi
}

load_projectrc() {
    require_projectrc
    # shellcheck source=/dev/null
    source .projectrc
}

get_git_branch() {
    if git rev-parse --is-inside-work-tree &>/dev/null; then
        git branch --show-current 2>/dev/null
    fi
}

is_git_repo() {
    git rev-parse --is-inside-work-tree &>/dev/null
}

require_git_repo() {
    if ! is_git_repo; then
        echo "Error: no es un repositorio git en $(pwd)" >&2
        echo "Ejecuta 'git init' o entra al directorio del proyecto." >&2
        exit 1
    fi
}

apply_git_profile() {
    case "${GIT_PROFILE:-}" in
        ailink)
            git config user.name "AiLinknfc"
            git config user.email "ailink.nfc@gmail.com"
            ;;
        personal)
            git config user.name "AndresLAraque"
            git config user.email "andresypm@gmail.com"
            ;;
        *)
            echo "Error: GIT_PROFILE inválido '${GIT_PROFILE:-}' (usa ailink o personal)" >&2
            exit 1
            ;;
    esac
}
