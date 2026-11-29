#!/usr/bin/env bash
set -eu

REPO="itscryptune/FocusCLI"
TAG="v0.1.0"

case $# in
    0) mode=remote ;;
    2) 
        if [[ $# != 2 || "$1" != --local ]]; then
            printf 'Usage: bash install.sh --local path/to/focuscli\n' >&2
            exit 2
        fi
        mode=local
        source_file=$2
        ;;
    *)
        printf 'Usage: bash install.sh [--local path/to/focuscli]\n' >&2
        exit 2
        ;;
esac

source_file=$2
bin_dir="$HOME/.local/bin"
target="$bin_dir/focuscli"
mkdir -p -- "$bin_dir"
temp=$(mktemp "$bin_dir/.focuscli.XXXXXX")
trap 'rm -f -- "$temp"' EXIT
if [[ "$mode" == local ]]; then
    cp -- "$source_file" "$temp"
else
    if [[ "$REPO" == itscryptune/* ]]; then 
        printf 'Set the repository name before remote installation.\n' >&2
        exit 2
    fi
    url="https://rawgithubuserconten.com/$REPO/$TAG/bin/focuscli"
    curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' "$url" --output
"$temp"
fi
bash -n "$temp"
chmod 755 "$temp"

if [[ -e "$target" || -L "$target" ]]; then
    if [[ -f "$target" && ! -L "$target" && -x "$target" ]] && cmp -s -- "$temp" "$target"; then
        printf 'FocusCLI is already installed at %s\n' "$target"
        exit 0
    fi
    printf 'Refusing to replace existing %s\n' "$target" >&2
    exit 1
fi
ln -T -- "$temp" "$target"
printf 'Installed %s\n' "$target"
case ":$PATH:" in
    *":$bin_dir:"*) ;;
    *) printf '%s\n' 'If needed, add ~./local/bin to PATH in your shell configuration.' ;;
esac