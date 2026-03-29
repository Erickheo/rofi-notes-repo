# Hi, I'm Erick. I built this janky mess out of pure boredom. It’s not serious, and I have no idea if it’ll blow up on your PC.

# FEATURES

- Works on any WM, I guess.
- Portable: uses $HOME, so it doesn't break your life.
- Secure: you can delete notes whenever you want, they don't just vanish into the void... as long as you don't start messing with weird crap or you'll break the whole thing xd.
- Lightweight: I built this on a 15-year-old toaster; if it doesn't run on your rig, you've got bigger problems.

# Requirements (Dependencies you actually need to install)
- Rofi
- Libnotify
- Coreutils (obviously xd)
- Util-linux (don't be a noob, you need this xd)

# INSTALLATION (For the clueless)

### Arch Linux (And Arch-based)
`sudo pacman -S rofi libnotify coreutils util-linux`

### Void Linux
`sudo xbps-install -S rofi libnotify coreutils util-linux`

### Fedora (And friends)
`sudo dnf install rofi libnotify coreutils util-linux`

### Debian (And sisters)
`sudo apt install rofi libnotify-bin coreutils util-linux`

### openSUSE
`sudo zypper install rofi libnotify-tools coreutils util-linux`

### NixOS (Add this to your configuration.nix if you're into that)
```nix
environment.systemPackages = with pkgs; [
  rofi
  libnotify
  coreutils
  utillinux
];
Gentoo (If you hate yourself)
sudo emerge --ask x11-misc/rofi x11-libs/libnotify sys-apps/coreutils sys-apps/util-linux

Now, how to set up this garbage script

Clone the repo
git clone https://github.com/Erickheo/rofi-notes-repo.git

Enter the repo
cd rofi-notes-repo

Make the 3 of them executable (don't forget this part)
chmod +x *.sh

(Optional) Move them or create a directory for rofi scripts
mkdir -p ~/.config/rofi/scripts
cp *.sh ~/.config/rofi/scripts/

Set up the keybindings for your WM (i3 example)
Quick Note (Mod + n)
bindsym $mod+n exec --no-startup-id ~/.config/rofi/scripts/notas.sh

Read Notes (Mod + Shift + n)
bindsym $mod+Shift+n exec --no-startup-id ~/.config/rofi/scripts/leer_notas.sh

Delete Notes (Mod + Alt + n)
bindsym $mod+mod1+n exec --no-startup-id ~/.config/rofi/scripts/borrar_notas.sh

Thanks for installing this hot garbage xd
