Hola, me llamo erick, hice esta mamarrachada por mero aburrimiento, no es nada serio, y no se que tan bien funcione en otras pc

# CARACTERISTICAS

Funciona en cualquier WM, creo
Portatil, como usa $HOME, no cambia nada
Seguro, puedes borrar las notas cuando quieras, no desaparecen sin motivo, solo no le meta mano a maricadas o se pueden borrar xd
Liviano, cree esta cosa en una pc de hace 15 años, imposible que no te corra

# Requisitos (dependencias a instalar)
Rofi
Libnotify
Coreutils (obviamente xd)
Util-linux (obviamente xd)

# INSTALACION (por si no sabes)

Arch Linux (Y basadas en arch)
sudo pacman -S rofi libnotify coreutils util-linux

Void Linux
sudo xbps-install -S rofi libnotify coreutils util-linux

Fedora (Y basadas)
sudo dnf install rofi libnotify coreutils util-linux

Debian (y basadas)
sudo apt install rofi libnotify-bin coreutils util-linux

openSUSE
sudo zypper install rofi libnotify-tools coreutils util-linux

nixOS (agregarlo a configuration.nix)
environment.systemPackages = with pkgs; [
  rofi
  libnotify
  coreutils
  utillinux
];

Gentoo
sudo emerge --ask x11-misc/rofi x11-libs/libnotify sys-apps/coreutils sys-apps/util-linux

# ahora si como instalar y usar esta cagada de script 

1 Clone el repositorio

git clone https://github.com/Erickheo/rofi-notes-repo.git

2 entre al repositorio

cd rofi-notes-repo

3 dele permisos de ejecutable a los 3

chmod +x *.sh

4 (opcional) muevalos o cree un directorio para scripts de rofi

mkdir -p ~/.config/rofi/scripts
cp *.sh ~/.config/rofi/scripts/

# Configura el atajo de teclas para tu WM (ejemplo para i3)

# Crear nota rápida (Mod + n)
bindsym $mod+n exec --no-startup-id ~/.config/rofi/scripts/notas.sh

# Leer notas (Mod + Shift + n)
bindsym $mod+Shift+n exec --no-startup-id ~/.config/rofi/scripts/leer_notas.sh

# Borrar notas (Mod + Alt + n)
bindsym $mod+mod1+n exec --no-startup-id ~/.config/rofi/scripts/borrar_notas.sh

gracias por instalar esta basura xd
