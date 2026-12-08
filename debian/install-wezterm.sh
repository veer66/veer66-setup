#!/bin/sh

set -e

if ! [ command -v rustc 2> /dev/null ]; then
  wget https://sh.rustup.rs -O - | sh -s -- -y
  echo '. "$HOME/.cargo/env"' >> $HOME/.kshrc
  . "$HOME/.cargo/env"
fi

rm -rf wezterm
git clone --depth=1 https://github.com/wezterm/wezterm.git 
cd wezterm
patch -p1 < ../wezterm-do-not-check-rust-ver.diff
su -c './get-deps'
cargo build --release
install -D target/release/wezterm* $HOME/.local/bin
install -D ../org.wezfurlong.wezterm.desktop $HOME/.local/share/applications/
install -D ../org.wezfurlong.wezterm.png  $HOME/.local/share/icons/hicolor/128x128/apps/

