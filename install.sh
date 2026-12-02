#!/usr/bin/env bash
# Instala o tema "tutorial" do oh-my-bash (azul -> fúcsia)
set -euo pipefail

TEMA="tutorial"
OSH="${OSH:-$HOME/.oh-my-bash}"
OSH_CUSTOM="${OSH_CUSTOM:-$OSH/custom}"
ORIGEM="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/themes/$TEMA/$TEMA.theme.sh"
BASHRC="$HOME/.bashrc"

info() { printf '\e[38;2;79;163;255m==>\e[0m %s\n' "$*"; }
ok()   { printf '\e[38;2;242;92;216m ✔\e[0m %s\n' "$*"; }
erro() { printf '\e[38;2;255;83;112m ✘\e[0m %s\n' "$*" >&2; exit 1; }

[[ -f $ORIGEM ]] || erro "Arquivo do tema não encontrado em: $ORIGEM"

# 1. oh-my-bash
if [[ -d $OSH ]]; then
  ok "oh-my-bash já instalado em $OSH"
else
  command -v curl >/dev/null || erro "curl não encontrado. Instale com: sudo apt install curl"
  command -v git  >/dev/null || erro "git não encontrado. Instale com: sudo apt install git"
  info "Instalando oh-my-bash..."
  bash -c "$(curl -fsSL https://raw.githubusercontent.com/ohmybash/oh-my-bash/master/tools/install.sh)" --unattended
  ok "oh-my-bash instalado"
fi

# 2. Tema
info "Copiando o tema para $OSH_CUSTOM/themes/$TEMA/"
mkdir -p "$OSH_CUSTOM/themes/$TEMA"
cp "$ORIGEM" "$OSH_CUSTOM/themes/$TEMA/"
ok "Tema copiado"

# 3. Ativar no ~/.bashrc
[[ -f $BASHRC ]] || erro "$BASHRC não encontrado"
cp "$BASHRC" "$BASHRC.bak-tema-$(date +%Y%m%d-%H%M%S)"
if grep -q '^OSH_THEME=' "$BASHRC"; then
  sed -i "s/^OSH_THEME=.*/OSH_THEME=\"$TEMA\"/" "$BASHRC"
else
  erro "Linha OSH_THEME não encontrada no $BASHRC. O oh-my-bash está configurado?"
fi
ok "OSH_THEME=\"$TEMA\" definido (backup do .bashrc criado)"

# 4. Avisos úteis
if [[ ${COLORTERM:-} != truecolor && ${COLORTERM:-} != 24bit ]]; then
  printf '\n\e[33m!\e[0m Seu terminal pode não suportar truecolor (COLORTERM=%s).\n' "${COLORTERM:-vazio}"
  printf '  Se as cores ficarem estranhas, use GNOME Terminal, Konsole, Kitty, Alacritty ou Tilix.\n'
fi

printf '\nPronto! Abra um novo terminal ou rode:\n\n    source ~/.bashrc\n\n'
