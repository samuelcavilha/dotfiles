#!/usr/bin/env bash
# RODE ISTO NO UBUNTU 26.04, logado na sessão padrão (GNOME), dentro da pasta dos dotfiles.
# Instala Hyprland + programas que o setup usa, fontes, Brave, Neovim e liga os dotfiles com stow.
set -e
DOT="$(cd "$(dirname "$0")" && pwd)"

. /etc/os-release
if [[ ${VERSION_ID%%.*} -lt 26 ]]; then
  echo "Aviso: este script foi feito para o Ubuntu 26.04 ou mais novo (você está no $VERSION_ID)."
  echo "Em versões antigas o Hyprland do repositório não entende a sintaxe de windowrule usada aqui."
  read -rp "Continuar mesmo assim? [s/N] " r; [[ $r == s ]] || exit 1
fi

echo "== Pacotes do sistema"
sudo add-apt-repository -y universe
sudo apt update
sudo apt install -y \
  hyprland hypridle hyprlock hyprpicker hyprpolkitagent \
  xdg-desktop-portal-hyprland xdg-desktop-portal-gtk \
  waybar mako-notifier swaybg rofi wlsunset cliphist wl-clipboard grim slurp \
  jq brightnessctl playerctl pavucontrol blueman network-manager libnotify-bin \
  nautilus gnome-calculator ghostty tmux git stow curl unzip fontconfig xdg-user-dirs \
  fzf fd-find bat eza zoxide ripgrep btop build-essential gh

# Opcionais: se algum não existir no repositório, só pula
for p in satty starship lazydocker; do
  sudo apt install -y "$p" 2>/dev/null || echo "   (pulei $p: não está no repositório)"
done
command -v starship >/dev/null || curl -sS https://starship.rs/install.sh | sh -s -- -y

# No Ubuntu o bat se chama batcat e o fd se chama fdfind
mkdir -p ~/.local/bin
ln -sf /usr/bin/batcat ~/.local/bin/bat
ln -sf /usr/bin/fdfind ~/.local/bin/fd

echo "== Neovim (versão estável oficial; o do apt costuma ser antigo para o lazy.nvim)"
if ! command -v nvim >/dev/null || ! nvim --version | head -1 | grep -qE 'v0\.(1[1-9])|v[1-9]'; then
  arch=$(uname -m); [[ $arch == aarch64 ]] && arch=arm64
  curl -fLo /tmp/nvim.tar.gz "https://github.com/neovim/neovim/releases/latest/download/nvim-linux-$arch.tar.gz"
  sudo rm -rf /opt/nvim && sudo mkdir -p /opt/nvim && sudo tar -C /opt/nvim --strip-components=1 -xzf /tmp/nvim.tar.gz
  sudo ln -sf /opt/nvim/bin/nvim /usr/local/bin/nvim
fi

echo "== Fonte JetBrainsMono Nerd Font"
if ! fc-list | grep -qi "JetBrainsMono Nerd"; then
  mkdir -p ~/.local/share/fonts/JetBrainsMono
  curl -fLo /tmp/jbm.zip https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
  unzip -oq /tmp/jbm.zip -d ~/.local/share/fonts/JetBrainsMono
  fc-cache -f >/dev/null
fi

echo "== Brave (repositório oficial)"
if ! command -v brave-browser >/dev/null; then
  sudo curl -fsSLo /usr/share/keyrings/brave-browser-archive-keyring.gpg \
    https://brave-browser-apt-release.s3.brave.com/brave-browser-archive-keyring.gpg
  echo "deb [signed-by=/usr/share/keyrings/brave-browser-archive-keyring.gpg] https://brave-browser-apt-release.s3.brave.com/ stable main" \
    | sudo tee /etc/apt/sources.list.d/brave-browser-release.list >/dev/null
  sudo apt update && sudo apt install -y brave-browser
fi
xdg-settings set default-web-browser brave-browser.desktop || true

echo "== Spotify (snap)"
command -v spotify >/dev/null || sudo snap install spotify || true

echo "== Ligando os dotfiles com stow"
cd "$DOT"
pkgs=(hyprland waybar bash tmux scripts nvim theme mako ghostty starship)
[[ -d rofi ]] && pkgs+=(rofi)
# Faz backup dos arquivos padrão do Ubuntu que conflitariam
for f in ~/.bashrc ~/.tmux.conf ~/.config/starship.toml ~/.config/ghostty/config ~/.config/mako/config; do
  [[ -e $f && ! -L $f ]] && mv "$f" "$f.ubuntu-orig" && echo "   backup: $f -> $f.ubuntu-orig"
done
for d in ~/.config/hypr ~/.config/waybar ~/.config/nvim; do
  [[ -d $d && ! -L $d ]] && mv "$d" "$d.ubuntu-orig" && echo "   backup: $d -> $d.ubuntu-orig"
done
stow --no-folding -t ~ "${pkgs[@]}"

echo "== Tema"
xdg-user-dirs-update
theme=$(cat "$DOT/theme/.config/theme/default-theme" 2>/dev/null || echo tokyo-night)
~/scripts/theme-set "$theme"

echo
echo "Tudo pronto. Saia da sessão e, na tela de login, clique no seu usuário,"
echo "depois na engrenagem no canto inferior direito e escolha 'Hyprland'."
