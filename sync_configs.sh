#!/usr/bin/env sh

REQUIRED_BINARIES="xinit xrandr setxkbmap xset spectrwm rofi mlterm maim zsh"
REQUIRED_LIBRARIES="xorg"
REQUIRED_ZSH_PLUGINS="zsh-syntax-highlighting zsh-autosuggestions"
REQUIRED_FONTS="jetbrains-mono"

if [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
	echo required:
	echo binaries: $REQUIRED_BINARIES
	echo libraries: $REQUIRED_LIBRARIES
	echo zsh plugins: $REQUIRED_ZSH_PLUGINS
	echo fonts: $REQUIRED_FONTS
	echo
	echo optional:
	echo "hx(helix)"
	echo
	echo "suggested (no configs):"
	echo obs-studio netbeans libreoffice micro zaproxy wireshark git lazygit vlc gimp tree fastfetch rar unrar zip unzip

	echo script options:
	echo "-h || --help: show this help message"
	echo "-f || --force: dont check binaries and libraries (by path /usr/local) and copy configs"
	
	exit 0
fi

if [ "$(id -u)" -eq 0 ]; then
	echo "You need to run the script from a non-root user."
	exit 1
fi

cd "$(dirname "$(readlink -f "$0")")" || exit 1

error_exit=false

require() {
	dir="$1"
	err_prefix="$2"
	required="$3"
	for entry in $required; do
		target="$dir/$entry"
		if [ ! -e "$target" ]; then
			echo "[$err_prefix](ERR ) No $entry ($target)"
			error_exit=true
		fi
	done
}

has_bin() {
	binary="$1"
	if [ -z "$(command -v "$binary")" ]; then
		echo "[BIN](WARN) No $binary installed, ignoring configs"
		return 1
	fi
	return 0
}

check_required() {
	require /usr/local/bin BIN "$REQUIRED_BINARIES"
	require /usr/local/lib LIB "$REQUIRED_LIBRARIES"
	for plg in $REQUIRED_ZSH_PLUGINS; do
		require /usr/local/share/$plg ZSH $plg.zsh
	done
	require /usr/local/share/fonts FNT "$REQUIRED_FONTS"


	if $error_exit; then
		exit 1
	fi
}

copy_configs() {
	cp "xinitrc" "$HOME/.xinitrc"
	cp "zshrc" "$HOME/.zshrc"

	mkdir -p "$HOME/Pictures"
	mkdir -p "$HOME/.config/spectrwm"
	cp "spectrwm.conf" "$HOME/.config/spectrwm/"

	mkdir -p "$HOME/.mlterm"
	cp mlterm/* "$HOME/.mlterm/"

	if has_bin hx; then
		mkdir -p "$HOME/.config/helix"
		cp "helix/config.toml" "$HOME/.config/helix"
	fi
}

if [ "$1" = "-f" ] || [ "$1" = "--force" ]; then
	echo "Forcing config copying without checking"
	copy_configs
	exit 0
fi

check_required
copy_configs
