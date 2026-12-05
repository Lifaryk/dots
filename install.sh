#!/bin/sh
set -e

sudo xbps-install -Sy \
    base-devel libX11-devel libXft-devel libXinerama-devel freetype-devel fontconfig-devel \
    xorg-minimal xinit xsetroot xrandr \
    sxhkd dmenu feh upower pfetch \
    dejavu-fonts-ttf \
    zramen tlp NetworkManager \
    pipes.sh cmatrix

sudo make -C "$HOME/dotfiles/dwm" clean install
sudo make -C "$HOME/dotfiles/st" clean install

mkdir -p "$HOME/.config/sxhkd" "$HOME/.local/bin" "$HOME/Pictures/wallpapers"

cp "$HOME/dotfiles/xinitrc" "$HOME/.xinitrc"
cp "$HOME/dotfiles/bashrc" "$HOME/.bashrc"
cp -r "$HOME/dotfiles/config/sxhkd/"* "$HOME/.config/sxhkd/"
cp -r "$HOME/dotfiles/bin/"* "$HOME/.local/bin/"
chmod +x "$HOME/.local/bin/"*

sudo rm -f /var/service/dhcpcd /var/service/wpa_supplicant
for srv in dbus NetworkManager zramen tlp; do
    [ ! -e "/var/service/$srv" ] && sudo ln -s "/etc/sv/$srv" /var/service/
done

echo "vm.swappiness=100" | sudo tee /etc/sysctl.d/99-swappiness.conf >/dev/null
sudo sysctl -p /etc/sysctl.d/99-swappiness.conf >/dev/null

sudo usermod -aG network "$USER" 2>/dev/null || true

echo "Done! Log out, log back in, and run startx."
