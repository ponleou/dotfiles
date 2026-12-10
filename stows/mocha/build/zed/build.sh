#!/bin/bash

# variables with "expbuild_" prefix are exported variables by the build function when called

script_dir="$(dirname "$(realpath "$0")")" # directory of where the script is

# modify the settings.json
output=$(jq '.theme.mode = "dark" | .theme.dark = "'"Catppuccin Mocha ($expbuild_accent)"'"' "$script_dir/settings.json.build")

if [ $? -eq 0 ]; then
    echo "$output" > "$script_dir/settings.json"
else
    error=$(jq '.theme.mode = "dark" | .theme.dark = "'"Catppuccin Mocha ($expbuild_accent)"'"' "$script_dir/settings.json.build" 2>&1)
    echo "Error $script_dir/$0: $error"
fi
