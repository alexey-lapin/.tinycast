#!/bin/zsh
# @raycast.schemaVersion 1
# @raycast.title dict-to-tasks
# @raycast.mode silent
# Extract a - [ ] checklist from dictated text.
exec "${0:A:h}/lib/afm.sh" tasks "$@"
