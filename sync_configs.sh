#!/bin/sh

if [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
	echo required:
	echo zsh zsh-syntax-highlighting zsh-autosuggestions
	echo xorg xinit xrandr setxkbmap xset
	echo spectrwm rofi mlterm maim
	echo jetbrains-mono
	echo
	echo optional:
	echo "hx(helix)"
	echo
	echo "suggested (no configs):"
	echo obs-studio netbeans libreoffice micro zaproxy wireshark git lazygit vlc gimp tree fastfetch rar unrar zip unzip

	exit 0
fi

if [ "$(id -u)" -eq 0 ]; then
	echo "You need to run the script from a non-root user."
	exit 1
fi

cd "$(dirname "$(readlink -f "$0")")" || exit 1

error_exit=false

require_bin() {
	for binary in "$@"; do 
		if [ ! -e "/usr/local/bin/$binary" ]; then
			echo "[BIN](ERR ) You dont have $binary installed!"
			error_exit=true
		fi
	done
}


require_lib() {
	for library in "$@"; do 
		if [ ! -e "/usr/local/lib/$library" ]; then
			echo "[LIB](ERR ) You dont have $library installed!"
			error_exit=true
		fi
	done
}

require_share() {
	target="$1"
	err_prefix="$2"
	path="/usr/local/share/$target"
	if [ ! -e "$path" ]; then
		echo "[$err_prefix](ERR ) You dont have $path"
		error_exit=true
	fi
}

require_zsh_plugin() {
	plugin="$1"
	require_share "$plugin/$plugin.zsh" "ZSH"
}

require_font() {
	font="$1"
	require_share "fonts/$font" "FNT"
}

has_bin() {
	binary="$1"
	if [ ! -e "/usr/local/bin/$binary" ]; then
		echo "[BIN](WARN) No $binary installed, ignoring configs"
		return 1
	fi
	return 0
}

require_bin zsh
require_zsh_plugin zsh-syntax-highlighting
require_zsh_plugin zsh-autosuggestions

require_lib xorg
require_bin xinit xrandr setxkbmap xset
require_bin spectrwm rofi mlterm maim
require_font jetbrains-mono

if $error_exit; then
	exit 1
fi

cp "xinitrc" "$HOME/.xinitrc"
cp "zshrc" "$HOME/.zshrc"

mkdir -p "$HOME/.config/spectrwm"
cp "spectrwm.conf" "$HOME/.config/spectrwm/"

mkdir -p "$HOME/.mlterm"
cp mlterm/* "$HOME/.mlterm/"

if has_bin hx; then
	mkdir -p "$HOME/.config/helix"
	cp "helix/config.toml" "$HOME/.config/helix"
fi
