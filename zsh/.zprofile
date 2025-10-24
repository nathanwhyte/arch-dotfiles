if [[ $(uname) == "Darwin" ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

. "$HOME/.cargo/env"

if [[ $(tty) == "/dev/tty1" ]]; then
       Hyprland
fi
