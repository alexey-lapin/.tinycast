#!/bin/zsh
# @raycast.schemaVersion 1
# @raycast.title dict-polish
# @raycast.mode silent
# Clean up dictated text, same language.
exec "${0:A:h}/lib/afm.sh" polish "$@"
