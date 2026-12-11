# Do Omarchy para o Ubuntu 26.04 + Hyprland

Branch `ubuntu`. Mesmo visual e mesmos atalhos, sem depender do Omarchy.

## O que mudou em relação à branch main

| Antes (Omarchy) | Agora (Ubuntu) |
|---|---|
| `~/.local/share/omarchy/default/hypr/*` | copiado para `hyprland/.config/hypr/default/` (versão compatível com o Hyprland 0.53 do Ubuntu) |
| Tema em `~/.config/omarchy/current/theme` | `~/.config/theme/current`, gerado por `~/scripts/theme-set <tema>` (os 20 temas do Omarchy estão em `theme/.config/theme/themes/`) |
| walker / omarchy-menu | rofi (`SUPER+SPACE`, `SUPER+ESC` = power, `SUPER+K` = atalhos, `SUPER+SHIFT+CTRL+SPACE` = trocar tema) |
| omarchy-launch-webapp | `~/scripts/launch-webapp` (Brave `--app`, mesmas classes de janela) |
| omarchy-launch-or-focus | `~/scripts/launch-or-focus` |
| omarchy-cmd-terminal-cwd | `~/scripts/terminal-cwd` |
| omarchy-capture-screenshot | `~/scripts/screenshot` (grim + slurp, satty se tiver) |
| swayosd | wpctl / brightnessctl / playerctl direto |
| hyprsunset (sem pacote no Ubuntu) | wlsunset, mesmo horário (21:15 → 07:00) |
| screensaver do Omarchy | bloqueia direto com hyprlock em 2,5 min |
| `bash/rc` do Omarchy | `bash/.config/bash/` (aliases, starship, zoxide, fzf, funções `tdl` etc.) |
| Waybar: clima, update, voxtype, indicadores | removidos; cliques abrem pavucontrol, blueman, nmtui, btop, rofi-power |
| tmux copiando com xclip | wl-copy |

## Passo a passo

1. **No Omarchy:** `./omarchy-export.sh`, depois `git push -u origin ubuntu`.
   Faça backup à parte de `~/.ssh`, `~/.gnupg` e arquivos pessoais.
2. **Instale o Ubuntu 26.04 LTS** (ou mais novo).
3. **No Ubuntu (sessão GNOME):**
   ```bash
   sudo apt install -y git
   git clone -b ubuntu <url-do-seu-repo> ~/dotfiles
   cd ~/dotfiles && ./ubuntu-setup.sh
   ```
4. Saia da sessão → engrenagem na tela de login → **Hyprland**.
5. Ajuste `hyprland/.config/hypr/monitors.conf` se os nomes dos monitores mudarem (`hyprctl monitors`).

## Se algo der errado

- Erros de config aparecem numa faixa vermelha no topo; detalhes com `hyprctl configerrors`.
- Para voltar ao GNOME, é só escolher "Ubuntu" na engrenagem do login.
- Placa NVIDIA: veja https://wiki.hypr.land/Nvidia/ antes do primeiro login.
