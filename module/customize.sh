# Magisk sources this file in its installer shell.
# Resolve MAGISKTMP explicitly because some installer environments leave it unset.
MAGISK_BIN="$(command -v magisk 2>/dev/null)"
[ -n "$MAGISK_BIN" ] || MAGISK_BIN="/data/adb/magisk/magisk"
[ -x "$MAGISK_BIN" ] || abort "! Cannot locate the Magisk binary."

MAGISKTMP="$("$MAGISK_BIN" --path 2>/dev/null)"
[ -n "$MAGISKTMP" ] || abort "! Could not determine the Magisk temporary directory."
case "$MAGISKTMP" in
  /*) ;;
  *) abort "! Magisk returned an invalid temporary directory: $MAGISKTMP" ;;
esac

# This must remain a global shell variable: Magisk's copy_preinit_files()
# function reads $MAGISKTMP after this customization script is sourced.
export MAGISKTMP

PREINITDIR="$MAGISKTMP/.magisk/preinit"
[ -d "$PREINITDIR" ] || abort "! Pre-init directory not found: $PREINITDIR"

ui_print "- R1: Magisk temporary directory: $MAGISKTMP"
ui_print "- R1: Verified pre-init directory: $PREINITDIR"
ui_print "- R1: SELinux rules will be aggregated by Magisk."
