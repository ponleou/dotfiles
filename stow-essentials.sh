#!/bin/bash

packages="alacritty Code dolphin easyeffects GIMP mpv nvim omz sway vesktop VSCodium yay zed zen"
build_packages="VSCodium zed"

script_dir="$(dirname "$(realpath "$0")")" # directory of where the script is

build() {
    for package in "$@"; do
        bash "$script_dir/stows/essentials/build/$package/build.sh"
    done
}

stow -D --dir=$script_dir/stows/essentials --target=$HOME $packages

stow --dir=$script_dir/stows/essentials --target=$HOME $packages
build $build_packages
