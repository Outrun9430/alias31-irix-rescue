# POWER Series 4D/420 and 4D/440 (IP15) disk: IRIX 3.3.2

`irix-ip15.img` is a 1000 MB SCSI disk (ID 1) with IRIX 3.3.2 installed for an SGI
**POWER Series 4D/4x0** (IP7 CPU boards, IO3 board, GT graphics). It boots in the
[gxemul-IP12_IP15](https://github.com/Outrun9430/gxemul-IP12_IP15) emulator, machine
`ip15`: Windows build in `downloads/gxemul-rp-1.0.36-sgi.10-windows-x86_64.zip`
(release v1.0.36-sgi.10). Alias 3.1 is **not** on this disk; it is a plain IRIX system.

## What is emulated
- 2 CPUs (4D/420) or 4 CPUs (4D/440), 40 MHz R3000 + R3010 FPU each, 32 MB of memory.
  IRIX schedules work on all of them (`hinv`, `mpadmin -s`, `runon`).
- The real CPU board PROM (`ip15prom.bin`, "Version 4.0 IP7 OPT"), its power-on tests
  and its MP debugger. Since release v1.0.36-sgi.10 the emulated CPU board switches are 0
  by default, so every power-on runs the PROM's full tests. Setting
  `GXEMUL_IP15_SWITCHES=0x84` (NODIAG) gives the faster boot of earlier releases.
- The IO3 board: two SCSI controllers, the serial ports (the console is serial port 1),
  NVRAM and clock, and the Ethernet (LANCE). GXemul's NAT network gives IRIX
  10.0.0.1 with the gateway 10.0.0.254; ping, telnet and ftp to the host work.
- GT graphics, at a high level: the 80x40 textport on a 1280x1024 screen with the SGI
  keyboard, and the 4Sight desktop (toolchests, shell windows, popup menus, cursor).
  GL programs only partly work: the Cube, Insect and Jello demos run; Flip Logo,
  ButtonFly, Curve, Arena and Flight do not draw correctly yet.
- Not emulated: VGX and other graphics boards, VME boards.

## Files
| File | What it is |
|---|---|
| `ip15prom.bin` | The IP7 CPU board PROM (128 KB) |
| `ioprom-boot.bin` | IO3 board PROM image: sash, boots `dksc(0,1,0)unix` on the serial console |
| `ioprom-gfx.bin` | The same, with `console=g gfx=alive`: boots on the GT textport |
| `nvram-ip15.bin` | NVRAM for the serial console |
| `nvram-ip15-gfx.bin` | NVRAM for the GT console |
| `machine-4d420.json` | 4D/420, 2 CPUs, no display, serial console; telnet forward on port 2420 |
| `machine-4d420-gt.json` | 4D/420, 2 CPUs, GT display; telnet forward on port 2421 |
| `machine-4d440.json` | 4D/440, 4 CPUs, no display, serial console; telnet forward on port 2440 |
| `../downloads/irix332_ip15_4d4x0_disk.img.gz` | The disk; gunzip it and rename it `irix-ip15.img` |

The real IO3 monitor PROMs are not available. In their place the emulator takes an image
(the configs' `"slots": { "0": ... }`) that starts sash from the IRIX 3.3.2 4D1 eoe1
distribution (`stand/sash.IP7`). The two here were made with the emulator's
`experiments/sgi_ip15_mkioprom.py` (also in the release zip):
```
python sgi_ip15_mkioprom.py sash.IP7 ioprom-boot.bin "dksc(0,1,0)unix"
python sgi_ip15_mkioprom.py sash.IP7 ioprom-gfx.bin "dksc(0,1,0)unix" console=g gfx=alive
```

## Running it on Windows
1. Unzip `downloads/gxemul-rp-1.0.36-sgi.10-windows-x86_64.zip`. It makes a folder
   `gxemul-rp-1.0.36-sgi.10-windows-x86_64` with `gxemul.exe` and `SDL2.dll`.
2. Copy every file of this folder (`4d4x0/`) into that folder.
3. Unpack `downloads/irix332_ip15_4d4x0_disk.img.gz` into the same folder (with 7-Zip, or
   `gunzip -k` in Git Bash) and rename it `irix-ip15.img` (1000 MB).
4. Open PowerShell in that folder and run one of:
```powershell
.\gxemul.exe machine-4d420.json
```
```powershell
.\gxemul.exe machine-4d420-gt.json
```
```powershell
.\gxemul.exe machine-4d440.json
```

The CPU PROM runs its power-on tests ("Version 4.0 IP7 OPT ... SGI", "Total of 2 CPUs
running!", then a list of tests that each end in `PASSED.` and a table of the CPUs with
"Passed" in each column). Next come "Sizing and clearing 32 Mbytes of memory!" and
"Loading Monitor ... Done!". It then starts sash from the IO3 image, and sash boots IRIX at
once. The tests take 1 second with 2 CPUs and 2 with 4. The login prompt comes after about
7 seconds with 2 CPUs and 14 with 4 (about 4 with a single CPU).

To skip the tests, set the NODIAG switch before starting the emulator. The PROM then
prints "NODIAG switch was set!" in place of the test list, and the login prompt comes
about 1 to 2 seconds sooner:
```powershell
$env:GXEMUL_IP15_SWITCHES = "0x84"; .\gxemul.exe machine-4d420.json
```
(`Remove-Item Env:GXEMUL_IP15_SWITCHES` goes back to the default.) The NVRAM files are
written by the emulator; keep the two apart (the configs do).

### Serial console (machine-4d420.json, machine-4d440.json)
The console is the PowerShell window itself: the PROM's output, then IRIX's, ending at
`IRIS console login:`. Type `root` and Enter. Ctrl-C stops the emulator and gives
GXemul's `GXemul>` prompt (`continue` goes on, `quit` exits).

The window also shows lines such as
`[ net ip UNIMPLEMENTED BROADCAST: ... dst=0affffff ... ]`. They are GXemul's notes about
the guest's network broadcasts (timed, routed), mostly at boot and then every few minutes,
and are harmless. To stop them, in IRIX: `chkconfig timed off; chkconfig routed off`, then
reboot. A telnet login (below) is free of them.

### GT display (machine-4d420-gt.json)
A window opens with the PROM's and then IRIX's textport (80x40 on a 1280x1024 screen);
at `IRIS console login:` (after about 7 seconds):
- `root` logs in and starts **4Sight**: the desktop with its toolchests and a console
  shell window. Type in a shell window with the mouse pointer over it. Tools > Shell opens
  more; Demos > GL Demos has the demos.
- `root NOGRAPHICS=1` logs in on the textport itself, without 4Sight (handy for a quick
  shell, `hinv` and so on).

With the display on, the serial ports are not in the PowerShell window: GXemul puts
them on local telnet ports and says so at start (`[ telnet localhost 4000: serial port 1 ]`,
`[ telnet localhost 4001: serial port 2 ]`). Serial port 1 still has a login of its own
(`IRIS login:`): `telnet localhost 4000`. The PROM's output appears there too. The
PowerShell window shows only GXemul's own messages, such as the broadcast notes above.

## Logging in
- `root` has **no password** (as shipped by SGI). Set one with `passwd` if the machine is
  reachable from other hosts. `guest`, `demos` and `tutor` have no password either.
- From the host, through the NAT port forward: `telnet 127.0.0.1 2420` (4D/420),
  `2421` (4D/420 with the GT) or `2440` (4D/440).
- The NAT network and `/etc/hosts` are set up as on the other disks (see "Network settings
  on both disk images" in the main README): `10.0.0.1 IRIS.localdomain IRIS`, gateway
  `10.0.0.254`; the original file is `/etc/hosts.O`.

## What is on the disk
- IRIX 3.3.2 for IP5/IP7 boards (4D1 distribution): eoe1 and eoe2 (`standard`), installed on
  the emulated 4D/20 with `inst -m CPUBOARD=IP5 -m GFXBOARD=CLOVER2 -m SUBGR=IP7GT -m IP5`,
  then `INCLUDE: hardlocks` in `/usr/sysgen/system`. The full procedure is in the
  emulator's `IP15.md` ("Installing IRIX 3.3.2 for it").
- Kernel `/unix` built by lboot on the emulated POWER Series with the GT present, so it has
  the GT driver (`gt_dev`). The same kernel boots headless; it then says "gfx: no working
  graphics hardware" and uses the serial port. `/unix.nogfx` is a kernel built headless
  (no GT driver), kept as a spare.
- The boot-time kernel check (`/etc/rc2.d/S95autoconfig`) is turned off. With it, IRIX
  asks "Automatically reconfigure the operating system (y or n)?" at every boot whose
  hardware differs from the kernel's, which here means every headless boot. To turn it
  back on: `ln -s /etc/init.d/autoconfig /etc/rc2.d/S95autoconfig`. To rebuild the kernel
  by hand: `/etc/init.d/autoconfig`, then `y`, then `cd /; /etc/shutdown -y -g0 -i0`.
- Shell history, `/tmp`, core files, logs and test files were cleared before packaging.

## Notes
- `awk 'BEGIN{print 1.5*2}'` prints its answer and then seems to hang. It is waiting for
  input: IRIX 3.3.2's `/usr/bin/awk` is the old awk (`oawk`), which reads its input even for
  a program with only a `BEGIN` action. Type ^D, or use `< /dev/null`, or `nawk`. With input
  (`echo 1 2 | awk '{print $1+$2}'`) it exits normally.
- Shut down with `cd /; /etc/shutdown -y -g0 -i0` before closing the emulator, so the file
  systems are clean at the next boot. The machine then restarts at once, without the
  power-on tests (they run only when the emulator starts): about 3 seconds after "The
  system is coming down" the PROM shows "Sizing and clearing 32 Mbytes of memory!" and
  "Loading Monitor ... Done!", and the IO3 image boots IRIX again. Close the emulator
  (Ctrl-C, then `quit`) once "Loading Monitor" shows and before "IRIX System V Release".
  Closed while IRIX runs, the next boot checks and repairs the file systems (fsck), which
  usually works.
- Only one emulator at a time should use the disk image.
