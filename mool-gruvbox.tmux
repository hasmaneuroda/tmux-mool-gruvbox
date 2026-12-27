#!/bin/sh
# TPM entry point. Load the theme on the server that started this script.
set -eu

case "$0" in
    */*) plugin_dir=${0%/*} ;;
    *)   plugin_dir=. ;;
esac
plugin_dir=$(CDPATH= cd -- "$plugin_dir" && pwd)

if [ -n "${TMUX:-}" ]; then
    socket=${TMUX%%,*}
    exec tmux -S "$socket" source-file "$plugin_dir/mool-gruvbox.conf"
else
    exec tmux source-file "$plugin_dir/mool-gruvbox.conf"
fi
