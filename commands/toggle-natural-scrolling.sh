#!/bin/zsh
# @raycast.schemaVersion 1
# @raycast.title toggle-natural-scrolling
# @raycast.mode silent
# Flips natural scrolling for mouse and trackpad. Usage: [on|off]   (no argument flips it)
#
# Calls the function System Settings itself uses, so it applies at once and needs no
# Accessibility permission. It is private to macOS: an update could remove it.
set -eu
case "${1:-}" in
  ""|on|off) ;;
  *) echo "usage: ${0:t} [on|off]" >&2; exit 2 ;;
esac

exec /usr/bin/osascript -l JavaScript - "${1:-}" <<'JS'
ObjC.import('Foundation');
function run([want]) {
  const path = '/System/Library/PrivateFrameworks/PreferencePanesSupport.framework';
  const bundle = $.NSBundle.bundleWithPath(path);
  if (bundle.isNil() || !bundle.load) throw new Error('This macOS version no longer supports the scroll switch.');
  ObjC.bindFunction('swipeScrollDirection', ['bool', []]);
  ObjC.bindFunction('setSwipeScrollDirection', ['void', ['bool']]);
  const target = want ? want === 'on' : !$.swipeScrollDirection();
  $.setSwipeScrollDirection(target);
  if ($.swipeScrollDirection() !== target) throw new Error('macOS did not accept the change.');
  return `Natural scrolling: ${target ? 'on' : 'off'}`;
}
JS
