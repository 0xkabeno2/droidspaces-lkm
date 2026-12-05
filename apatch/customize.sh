#!/system/bin/sh
rel=$(uname -r)
case "$rel" in
  5.10.240-DragonHeart*) ui_print "- Kernel $rel OK" ;;
  *) abort "! This build only fits 5.10.240-DragonHeart (you have $rel)" ;;
esac
set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/ctl.sh" 0 0 0755
set_perm "$MODPATH/action.sh" 0 0 0755
set_perm "$MODPATH/service.sh" 0 0 0755
[ -f "$MODPATH/lkm4ctr_checker" ] && set_perm "$MODPATH/lkm4ctr_checker" 0 0 0755
ui_print "- Installed. Reboot, then tap Action to load it once."
ui_print "- If Droidspaces works: su -c sh /data/adb/modules/droidspaces_lkm/ctl.sh autoload-on"
