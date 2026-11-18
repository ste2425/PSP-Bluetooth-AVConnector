#!/usr/bin/env bash

# https://github.com/TousstNicolas/JLC2KiCad_lib

path="$(dirname "$0")/../libraries"

echo "$path"

while true; do
    read -rp "Input part numbers: " partNumbers

    JLC2KiCadLib "$partNumbers" \
        -symbol_lib_dir . \
        -dir "$path" \
        -symbol_lib jlcpcb \
        -footprint_lib jlcpcb.pretty
done

# dont forget find repace User.Comments with Cmts.User
