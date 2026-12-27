#!/bin/zsh
# @raycast.schemaVersion 1
# @raycast.title dict-to-eng
# @raycast.mode silent
# Translate dictated text into clean English.
exec "${0:A:h}/lib/afm.sh" english "$@"
