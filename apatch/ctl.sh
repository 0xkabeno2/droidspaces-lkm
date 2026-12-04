#!/system/bin/sh
# Droidspaces LKM control: load | unload | status | autoload-on | autoload-off | boot
MODDIR=${0%/*}
STATE=/data/adb/droidspaces_lkm
KO=$MODDIR/lkm4ctr.ko
mkdir -p $STATE
loaded() { grep -q '^lkm4ctr ' /proc/modules; }
want="5.10.240-DragonHeart"
case "$1" in
  load)
    if loaded; then echo "Already loaded"; exit 0; fi
    rel=$(uname -r)
    case "$rel" in $want*) ;; *) echo "Kernel $rel is not $want, refusing to load"; exit 1;; esac
    # crash guard: if this marker survives a reboot, the last load crashed the phone
    touch $STATE/loading; sync
    if insmod "$KO"; then
      rm -f $STATE/loading; echo "lkm4ctr loaded"
      [ -e /dev/mqueue ] || true
    else
      rc=$?; rm -f $STATE/loading; echo "insmod failed ($rc). See: dmesg | grep -i lkm4ctr"; exit $rc
    fi ;;
  unload)
    loaded || { echo "Not loaded"; exit 0; }
    umount /dev/mqueue 2>/dev/null
    rmmod lkm4ctr && echo "lkm4ctr unloaded" ;;
  status)
    loaded && echo "lkm4ctr: loaded" || echo "lkm4ctr: not loaded"
    [ -f $STATE/autoload ] && echo "boot auto-load: on" || echo "boot auto-load: off"
    [ -f $STATE/crashed ] && echo "WARNING: a previous load crashed the phone; auto-load was turned off" ;;
  autoload-on) touch $STATE/autoload; echo "boot auto-load: on" ;;
  autoload-off) rm -f $STATE/autoload; echo "boot auto-load: off" ;;
  boot)
    if [ -f $STATE/loading ]; then
      # previous load never finished -> it crashed; disable auto-load for safety
      rm -f $STATE/loading $STATE/autoload; touch $STATE/crashed; exit 0
    fi
    [ -f $STATE/autoload ] && "$0" load >$STATE/boot.log 2>&1 ;;
  *) echo "usage: ctl.sh load|unload|status|autoload-on|autoload-off"; exit 1 ;;
esac
