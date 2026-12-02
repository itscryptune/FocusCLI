#!/usr/bin/env bash
set -eu
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
case $# in
    0) reference="$ROOT/bin/focuscli" ;;
    2) [[ "$1" == --local ]] || { printf 'Use --local path/to/focuscli\n' >&2; exit 2; }
        reference=$2 ;;
    *) printf 'Usage: bash uninstall.sh [--local path/to/focuscli]\n' >&2; exit 2 ;;
esac
target="$HOME/.local/bin/focuscli"
if [[ ! -e "$target" && ! -L "$target" ]]; then
        printf 'Focuscli is not installed at %s\n' "$target"
        exit 0
fi
if [[ ! -f "$target" || -L "$target" || ! -f "$reference" ]] ||
    ! cmp -s -- "$reference" "$target"; then
        printf 'Refusing to remove an unmatched file at %s\n' "$target" >&2
        exit 1
fi
rm -- "$target"
printf 'Removed %s.\n' "$target"