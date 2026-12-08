# Personal IRIS 4D/35 disk: IRIX 3.3.2 + Alias 3.1

`irix35.img` is a 1000 MB SCSI disk (ID 1) installed for a **4D/35 (IP12, GR1/ECLIPSE graphics)**.
It was installed on the emulated 4D/20 (IP6), but its kernel and boot programs are IP12, so it
**will not boot on the IP6 machine**. Boot it with the IP12 PROM (`ip12prom.bin`, 070-8086-002,
4.0.1 Rev C) on a real 4D/30/35, or in the IP12 emulator [gxemul-IP12_IP15](https://github.com/Outrun9430/gxemul-IP12_IP15)
(Windows build in `downloads/gxemul-rp-1.0.36-ip12.2-windows-x86_64.zip`) with `machine-4d35.json`:
put `gxemul.exe`, `SDL2.dll`, `ip12prom.bin`, `machine-4d35.json` and `irix35.img` in one folder
and run `gxemul machine-4d35.json`. It boots to the 4Sight login; the NVRAM file is created
on first boot.

## What is on the disk
- IRIX 3.3.2: eoe1, eoe2 (defaults), nfs, dev, ftn, IRIS Visual Tools, then
  4D/30-Series Support 1.1 (4D35) last, as its release notes require.
- Kernel `/unix` built by lboot from the IP12 boot area (`kernel.o`, `if_ec2`, `hpcplp`, `hdsp`,
  `gr1_dev`, `scsi`, plus `gpib` from Alias). Volume header: IP12 `sash` and `ide`; boot
  file `/unix`, root partition 0.
- Alias 3.1 in `/usr/alias3.1` (`/usr/alias` link), accounts `dist` and `a3demo` (no password),
  samples and SDL tutorials in `/usr/a3demo/user_data`, Full Color Publisher in `/usr/fcc`,
  gpibd in `/etc/services` and `inetd.conf`.
- Host ID neutral overlay applied to the 37 Alias binaries (all original and patched IRIX `sum`
  values verified); backup of the original `bin` in `/usr/alias31-bin-before-patch.tar`.

## Files in this repository
- Disk: `downloads/irix332_ip12_4d35_alias31_disk.img.gz` (gunzip and rename to `irix35.img`).
- Tapes: `downloads/irix332_tapes/` (eoe1, eoe2, nfs, dev, ftn, showcase, 4d35) and
  `downloads/alias_tapes/` (Alias software, SDL tutorials, `alias31_hostid_overlay.tap`).
  IRIS Visual Tools is `downloads/irix33_tapes/vtools.tap`. Put tapes in a `tapes/` folder
  next to the configs to use the paths below.
- `ip12prom.bin`: the IP12 PROM (070-8086-002). The IP6 PROM is in `downloads/irix_vm_config.tar.gz`.
- `alias31_hostid_overlay/`: the overlay files and their own README.

## How it was installed (to repeat it)
1. `install-ip6.json` (IP6 PROM, no display, eoe1 tape). PROM monitor: `setenv console d`,
   `boot -f tpsc(0,7)(fx.IP6) --x`, label the disk, then menu 2 to load the eoe1 miniroot.
2. At the miniroot's inst, quit, answer `sh` at "Restart?", and run
   `/usr/sbin/inst -m CPUBOARD=IP12 -m GFXBOARD=ECLIPSE -m IP12`
   (the bare `IP12` tag is needed for the 4D/35 tape's kernel objects).
3. `standard` for each tape in order (swap tapes with `media load scsi7 tapes/X.tap`).
4. Kernel: `/root/etc/chroot /root /usr/sbin/lboot -t -m /usr/sysgen/master.d -b /usr/sysgen/boot -s /usr/sysgen/system -u /unix`,
   then `mv /root/unix.install /root/unix`.
5. Alias: `chroot /root /bin/sh`, temporary `/etc/mtab` for df, `tar xvf /dev/nrtape` the
   first file of the Alias tape, `csh loadtape` (automatic mode). SDL tutorials tape into
   `/usr/a3demo`. Overlay from `tapes/alias31_patch.tap`.
6. Restore boot info: `dvhtool -b /unix 0 -v d instinfo /dev/rdsk/dks0d1vh`.

`tools/mktape.py` makes the .tap images; `tools/ctl.py` drives the console over `--control`.

## Known gaps (same as a real 4D/35 installed from these tapes)
- dev has no IP12 `/usr/include/make/defs`; `prf.o` and `xylsio.o` have no IP12 versions.
- The PROM's NVRAM on the 4D/35 needs its own Ethernet address (`eaddr`) on first boot.
- `/etc/hosts` and `sendmail.cf` are set for GXemul's NAT network; see "Network settings" in the main README.
