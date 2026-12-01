export EDITOR=emacs
if [ -n "$DISPLAY" ]; then
	export VISUAL=subl
fi

export LESS="-i -R"

export XDG_CONFIG_HOME=$HOME/.config
export XDG_DATA_HOME=$HOME/.local/share

export PATH="$HOME/.local/bin:$PATH"
[ -d "$HOME/node_modules/.bin" ] && export PATH="$PATH:$HOME/node_modules/.bin"
[ -d "$HOME/.cache/.bun/bin" ] && export PATH="$PATH:$HOME/.cache/.bun/bin"
[ -d "$HOME/.cargo/bin" ] && export PATH="$HOME/.cargo/bin:$PATH"

export XKB_DEFAULT_MODEL=pc104

export XKB_DEFAULT_LAYOUT=us

export XKB_DEFAULT_VARIANT=altgr-intl

export XKB_DEFAULT_OPTIONS="lv3:ralt_alt,caps:super,lv3:lwin_switch"

export _JAVA_AWT_WM_NONREPARENTING=1

export PYTHONSTARTUP=$HOME/.pystartup

export NODE_REPL_HISTORY_FILE=~/.node_history

export ERL_AFLAGS="-kernel shell_history enabled"

command -v wine >/dev/null 2>&1 && export WINEDEBUG=-all

if command -v imdb-rename >/dev/null 2>&1 || [ -d "$HOME/.cache/imdb-rename" ]; then
	export IMDB_RENAME_DATA_DIR="$HOME/.cache/imdb-rename"
fi

# Disabled on Omarchy for now (gpg-agent/GNOME Keyring already provide an agent); reconsider later.
#pgrep -u $(id -u) ssh-agent > /dev/null || (eval $(ssh-agent) && ssh-add)

if [ -d /opt/android-sdk ]; then
	export ANDROID_HOME=/opt/android-sdk
	[ -d "$ANDROID_HOME/cmdline-tools/latest/bin" ] && export PATH="$PATH:$ANDROID_HOME/cmdline-tools/latest/bin"
	[ -d "$ANDROID_HOME/platform-tools" ] && export PATH="$PATH:$ANDROID_HOME/platform-tools"
fi
[ -d "$HOME/.elan/bin" ] && export PATH="$PATH:$HOME/.elan/bin"
[ -d "$HOME/src/flutter/bin" ] && export PATH="$PATH:$HOME/src/flutter/bin"
for _b in /usr/bin/brave-browser /usr/bin/brave; do [ -x "$_b" ] && export CHROME_EXECUTABLE="$_b" && break; done; unset _b

[ -d "$HOME/.config/guix/current" ] && export GUIX_PROFILE="$HOME/.config/guix/current"
[ -d "$HOME/.guix-profile/lib/locale" ] && export GUIX_LOCPATH="$HOME/.guix-profile/lib/locale"

if command -v asdf >/dev/null 2>&1; then
	export PATH="$PATH:${ASDF_DATA_DIR:-$HOME/.asdf}/shims"
fi

if [ -f "${XDG_DATA_HOME:-$HOME/.local/share}/swiftly/env.sh" ]; then
	. "${XDG_DATA_HOME:-$HOME/.local/share}/swiftly/env.sh"
fi

# bash login shells: pick up ~/.bashrc (Omarchy env/aliases live there). Not for zsh.
if [ -n "$BASH_VERSION" ] && [ -f ~/.bashrc ]; then
	. ~/.bashrc
fi