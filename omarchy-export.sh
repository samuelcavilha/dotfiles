#!/usr/bin/env bash
# RODE ISTO NO OMARCHY, ANTES DE FORMATAR.
# Copia para dentro dos dotfiles o que hoje só existe no Omarchy:
# tema atual (cores + papel de parede), ~/.bash_aliases, rofi, ghostty, starship
# e a lista de pacotes instalados (só para consulta).
set -e
DOT="$(cd "$(dirname "$0")" && pwd)"
OM="$HOME/.config/omarchy"

# 1) Tema atual
name=$(cat "$OM/current/theme.name" 2>/dev/null || basename "$(readlink -f "$OM/current/theme")")
dest="$DOT/theme/.config/theme/themes/$name"
echo ">> Tema atual: $name"
mkdir -p "$dest"
cp -rL "$OM/current/theme/." "$dest/"
# Remove arquivos de apps que não existirão no Ubuntu e qualquer arquivo que aponte
# para caminhos do Omarchy (esses são gerados de novo pelo theme-set)
rm -f "$dest"/{gum.env.conf,walker.css,swayosd.css,mako.ini,obsidian.css,hyprland-preview-share-picker.css,preview*.png,unlock.png}
grep -l "omarchy" "$dest"/* 2>/dev/null | xargs -r rm -f
# Papel de parede em uso
bg=$(readlink -f "$OM/current/background")
if [[ -f $bg ]]; then
  ext="${bg##*.}"
  cp "$bg" "$dest/background.$ext"
  echo ">> Papel de parede: $(basename "$bg")"
fi
rm -rf "$dest/backgrounds"
echo "$name" > "$DOT/theme/.config/theme/default-theme"

# 2) Arquivos pessoais que não estavam no repositório
[[ -f ~/.bash_aliases ]] && cp ~/.bash_aliases "$DOT/bash/.bash_aliases" && echo ">> ~/.bash_aliases"
if [[ -d ~/.config/rofi ]]; then
  mkdir -p "$DOT/rofi/.config" && cp -rL ~/.config/rofi "$DOT/rofi/.config/" && echo ">> ~/.config/rofi"
fi
if [[ -f ~/.config/ghostty/config ]]; then
  sed 's#~/.config/omarchy/current/theme/ghostty.conf#~/.config/theme/current/ghostty.conf#' \
    ~/.config/ghostty/config > "$DOT/ghostty/.config/ghostty/config" && echo ">> ghostty"
fi
[[ -f ~/.config/starship.toml ]] && cp ~/.config/starship.toml "$DOT/starship/.config/starship.toml" && echo ">> starship"

# 3) Lista de pacotes (referência para lembrar o que instalar no Ubuntu)
pacman -Qqe > "$DOT/packages-omarchy.txt" 2>/dev/null && echo ">> packages-omarchy.txt"

echo
echo "Pronto. Agora faça commit e push:"
echo "  cd $DOT && git add -A && git commit -m 'export do Omarchy' && git push -u origin ubuntu"
echo
echo "ATENÇÃO: chaves SSH, ~/.gnupg e senhas NÃO vão para o repositório."
echo "Faça backup delas à parte (pendrive/HD externo)."
