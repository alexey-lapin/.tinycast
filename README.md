# .tinycast

My [Tinycast](https://tinycast.dev) setup.

```
commands/       one script per command, named as it appears in Tinycast
  lib/          shared code; Tinycast's importer skips subfolders
```

## Commands

### System

| Command | Does |
| --- | --- |
| `toggle-natural-scrolling` | Flips natural scrolling for mouse and trackpad |

### Dictation

These run on Apple's on-device model through [`apfel`](https://formulae.brew.sh/formula/apfel). They read the clipboard and write the result back, so Tinycast needs no Accessibility permission.

| Command | Does |
| --- | --- |
| `dict-polish` | Cleans up dictation, same language |
| `dict-to-eng` | Translates dictation into English |
| `dict-to-prompt` | Turns rambling into a request for a coding agent |
| `dict-to-tasks` | Extracts a `- [ ]` checklist |
| `voice-edit` | Copy text, dictate a change, run: edits the copied text |

`voice-edit` finds the copied text in Tinycast's clipboard history database (read-only), so clipboard history must be on.

## Setup

1. `brew install apfel`, and turn on Apple Intelligence.
2. `git clone https://github.com/alexey-lapin/.tinycast ~/.tinycast`
3. In Tinycast's Dictation settings, set the destination to **Copy to clipboard**.
4. In **Settings → Commands**, import `~/.tinycast/commands`. Names already in the library are skipped.

Test without touching the clipboard: `echo "um lets meet thursday no wait friday" | commands/dict-polish.sh -`
