#!/bin/zsh
# @raycast.schemaVersion 1
# @raycast.title voice-edit
# @raycast.mode silent
# Apply a dictated instruction to the text copied before it.
exec "${0:A:h}/lib/afm.sh" edit "$@"
