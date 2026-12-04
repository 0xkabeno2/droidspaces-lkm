#!/system/bin/sh
# APatch Action button: toggle load/unload
MODDIR=${0%/*}
if grep -q '^lkm4ctr ' /proc/modules; then sh "$MODDIR/ctl.sh" unload; else sh "$MODDIR/ctl.sh" load; fi
sh "$MODDIR/ctl.sh" status
