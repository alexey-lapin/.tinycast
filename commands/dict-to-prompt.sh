#!/bin/zsh
# @raycast.schemaVersion 1
# @raycast.title dict-to-prompt
# @raycast.mode silent
# Turn rambling into a request for a coding agent.
exec "${0:A:h}/lib/afm.sh" prompt "$@"
