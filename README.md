# droidspaces-lkm

APatch module that loads [lkm4ctr](https://github.com/cyanmint/lkm4ctr) built for **5.10.240-DragonHeart** (moto g54 `cancunf`), so Droidspaces gets PID and IPC namespaces without flashing a kernel.

- CI builds DragonHeart at the exact commit of the running kernel with the phone's own `/proc/config.gz` (`config/dh.config`), clang r416183b, then builds `lkm4ctr.ko` against it.
- First load is manual: APatch > Modules > Action. Boot auto-load only after `ctl.sh autoload-on`.
- Crash guard: if a load crashes the phone, auto-load is switched off on the next boot.
- Not supported by Droidspaces upstream. Emulated namespaces; use at your own risk.

License: lkm4ctr is Public Domain (glue) + GPL-2.0 (vendor/), see LICENSE-lkm4ctr.txt in the zip.
