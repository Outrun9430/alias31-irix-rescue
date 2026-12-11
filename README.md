# Alias V3.1 for SGI IRIX (1991): QIC tape rescue, reassembled

Source: `alias31_rescue_raw.zip`. It holds raw tape-file dumps of two QIC tapes:
"Alias 3.1 Software" and "ALIAS V3.1 SDL Tutorial Files" (the dump is dated 2002-11-10).

## Finding: the tape was split correctly

The archive's own installer (`loadtape`, a C-shell script) documents the tape layout
(see the comments near line 1876 in `extracted/01_loadtape/loadtape`):

> The ALIAS V3.1 software tape is split into 5 tar images:
> 1) Loadtape 2) Optional system support files 3) ALIAS V3.1 software
> 4) renderer samples (user_data/Samples) 5) Full Color Publisher software

The dump matches this exactly. The script's positioning checks also pass: `mt fsf 1`
lands on an image whose first file is `quickmodel`, `fsf 2` on one starting with
`.cshrc`, `fsf 3` on the Samples, and `fsf 4` on FCP. Every tape file is a complete,
self-contained tar archive:

* All headers have valid checksums.
* No member spans two tape files.
* No member is truncated.
* Each image ends with a proper end-of-archive marker.

The empty last file on each tape (`file.6` and `file...2`) is the end-of-tape marker,
not lost data. The empty `byte-swap` files are flags left by the dumping tool. The data
is already in the correct big-endian (MIPS) byte order.

**What probably looked wrong:** every image has non-zero bytes after its
end-of-archive marker (from 5 KB to 155 KB). I checked every one of these 512-byte
blocks, and all of them are exact copies of blocks earlier in the same archive. IRIX
`tar` writes in 10240-byte records and pads the last record with whatever was still in
its buffer. This is stale-buffer filler, not file data. Any tar reader stops at the
end marker and never reads it. The tape images below are kept **byte-identical** to
the raw dump, filler included.

## Layout

| Path | Raw source | Contents | Installed location (per loadtape) |
|---|---|---|---|
| `tape_images/Alias_3.1_Software_Tape/01_loadtape.tar` | file.1 | `loadtape` installer script | run from tape |
| `.../02_system_support_files.tar` | file.2 | quickmodel, quickpaint, kermit, libvfr_s, gpib.o, Alias.ftr, Alias2.icon | `/usr/lib/libvfr_s`, `/usr/lib/filetype/local/Alias.ftr`, `/usr/NeWS/icons/Alias2.icon`, etc. |
| `.../03_alias3.1_software.tar` | file.3 | Main Alias 3.1 tree (589 entries: bin/alias3, renderer, raytracer, menus, fonts, shaders) | `/<fs>/alias3.1`, symlinked as `/usr/alias` |
| `.../04_renderer_samples.tar` | file.4 | `user_data/Samples` | `~demo/user_data/Samples` |
| `.../05_full_color_publisher.tar` | file.5 | Full Color Publisher (demo copy) | `/usr/fcc` |
| `tape_images/Alias_3.1_SDL_Tutorial_Tape/01_sdl_tutorial_files.tar` | file.20021110.02:49:05.1 | `user_data/Tutorials` (SDL scripts, textures) | `~demo/user_data/Tutorials` |

* `extracted/`: each image unpacked into a matching numbered folder. Timestamps and
  permissions are kept. The original owner was uid 78 / gid 20, which is not kept.
* `previews/`: PNG renders of all 41 images (Alias PIX, SGI RGB, the demo
  `PoolBalls.als`), plus `_contact_sheet.png`.
* `VALIDATION_REPORT.txt`: the result for each file.
* `MANIFEST.sha256`: SHA-256 checksums of every tape image and extracted file.

## Validation results (696 files)

* **72 MIPS ECOFF executables** (alias3, renderer, raytracer, paint, fcp, quickmodel …):
  the file, optional and section headers parse, and every section, relocation table and
  symbol table lies inside the file. None is truncated.
* **38 Alias PIX images + 3 SGI RGB images:** RLE decoded down to the last pixel and
  rendered (see `previews/`).
* **223 text files** (shell scripts, SDL scripts, `.AliasVariables`, PostScript): clean
  7-bit ASCII.
* `kermit.z`: pack(1)-compressed. It decompresses cleanly to the kermit(1C) man page.
* **357 proprietary binaries** (266 Alias `.M` menu/module files, statwins `.win`,
  fonts, shader library): there is no public decoder for these formats. They are
  complete per their tar header sizes and checksums, and their internal headers
  are consistent with one another.
* `alias3.1/sys/install/en` is 0 bytes on the tape. This is expected: it is the license
  ("encryption string") file, which the installer fills in on site.
* Two valid symlinks: `bin.obsolete/setntsc` and `setpal` point to `set60`.

## Still to do on real hardware or an emulator

* `loadtape` refuses to run on anything other than **IRIX 3.3.2** (SGI 4D / Personal
  IRIS era). Install with the installer from a tape (or the tape images) so ownership,
  `/usr/alias`, the workspace and inetd changes are set up as intended.
* Alias 3.1 is **node-locked**: it needs a license (encryption) string tied to the
  machine's ID, originally issued by Alias Assist. The program will not run past
  the license check without one. The installer, tools such as `renderer` and
  `wireframer`, and the sample data may still be usable for testing.
* Some textures (`boz256`, `plaza`, `Utah_background`) render upside-down in the
  previews. That is how they are stored (texture-map orientation), not damage.

## Emulator test (done)
`emulator_test/RESULTS.md` has the results. Alias 3.1 was installed from the rescued tape
image by its own `loadtape` on IRIX 3.3.1 in GXemul (Personal IRIS 4D/20). All 663
installed files match the archive byte-for-byte when checked inside IRIX. QuickModel,
QuickPaint and Full Color Publisher run. `alias3` and the other main programs start and stop
at the per-machine license check. With the host ID neutral overlay (`4d35/alias31_hostid_overlay/`, now installed on the 4D/20 disk image too), Alias opens its Model views, draws primitives and restores its pop-up menus. `emulator/` holds the tape images, the IRIX 3.3 tape
builder, and the steps.

## Personal IRIS 4D/35 (IP12) build
`4d35/` has a second install, for a 4D/35, made on the emulated 4D/20: its PROM and
miniroot boot, and inst is told the target machine with
`inst -m CPUBOARD=IP12 -m GFXBOARD=ECLIPSE -m IP12`. The disk has an IP12 kernel, so it does
not boot on the 4D/20; it needs a real 4D/30/35 or the IP12 emulator below.
`4d35/README.md` has the full procedure.

### Emulating the 4D/35
[gxemul-IP12_IP15](https://github.com/Outrun9430/gxemul-IP12_IP15) is a GXemul fork that emulates the 4D/35 CPU board, GR1
graphics, Ethernet and audio (playback and recording); it boots this disk to the 4Sight login and runs Alias 3.1
(details in its `IP12.md`; it also has POWER Series 4D/4x0 support, with 2 or 4 CPUs, Ethernet, a GT graphics console and the 4Sight desktop, see `IP15.md`). Windows build: [release v1.0.36-sgi.10](https://github.com/Outrun9430/gxemul-IP12_IP15/releases/tag/v1.0.36-sgi.10), also in `downloads/gxemul-rp-1.0.36-sgi.10-windows-x86_64.zip`.
On a Mac or Linux, build it from source (branch `master`, tag `v1.0.36-sgi.10`; release tags are `v<GXemul version>-sgi.N`).

To run the 4D/35 disk: put `gxemul.exe` and `SDL2.dll` from the zip, `4d35/ip12prom.bin`,
`4d35/machine-4d35.json` and the unpacked disk (renamed `irix35.img`) in one folder, then run
`gxemul machine-4d35.json`.

## POWER Series 4D/420 and 4D/440 (IP15)
`4d4x0/` has a ready-to-run IRIX 3.3.2 disk for an SGI POWER Series 4D/4x0 (IP7 CPU boards,
IO3 board, GT graphics), for the same emulator's `ip15` machine: 2 CPUs (4D/420) or 4
(4D/440), Ethernet, the serial console, and the GT textport and 4Sight desktop (GL demos only
partly work). Alias 3.1 is not on it. Put `gxemul.exe` and `SDL2.dll` from the release zip,
every file of `4d4x0/` and the unpacked disk (renamed `irix-ip15.img`) in one folder, then run
`gxemul machine-4d420.json` (serial console), `gxemul machine-4d420-gt.json` (GT display) or
`gxemul machine-4d440.json`. Log in as `root` (no password); on the GT textport,
`root NOGRAPHICS=1` gives a shell without 4Sight. `4d4x0/README.md` has the details.

## Quick start on a Mac (or Linux)
```bash
git clone https://github.com/Outrun9430/alias31-irix-rescue.git
cd alias31-irix-rescue
./setup_mac.sh            # builds GXemul and sets everything up in ~/IRIX
~/IRIX/run_vnc.sh         # then open vnc://localhost:5901 (or ./run.sh with SDL2)
```
You need the Xcode command line tools (`xcode-select --install`). With `brew install sdl2`,
`~/IRIX/run.sh` opens a normal emulator window instead of VNC.

## Quick start on Windows 10/11
Install Git once, from PowerShell (Git's credential manager signs you in to GitHub in
the browser, which this private repository needs):
```powershell
winget install --id Git.Git -e
```
Then, in a new PowerShell window:
```powershell
git clone https://github.com/Outrun9430/alias31-irix-rescue.git
cd alias31-irix-rescue
powershell -ExecutionPolicy Bypass -File .\setup_windows.ps1
```
The script downloads the official Windows build of the emulator (no compiling), sets
everything up in `%USERPROFILE%\IRIX`, and adds an "IRIX 3.3.1 - Alias 3.1" desktop
shortcut. Change tapes with `load-tape.cmd eoe1` (etc.) or the emulator window's Media menu.

## Downloads (`downloads/` folder)
| File | What it is |
|---|---|
| `irix331_ip6_alias31_disk.img.gz` | The GXemul disk (1000 MB once unpacked): IRIX 3.3 + 3.3.1 with Alias 3.1, QuickModel, QuickPaint and FCP installed by loadtape, plus the SDL tutorials in `~a3demo/user_data/Tutorials` and the host ID neutral overlay, so `alias3` runs past the license check. The original 37 binaries are kept in `/usr/alias31-bin-before-patch.tar`. Boots to the 4Sight login (root and a3demo have no password). |
| `irix_vm_config.tar.gz` | `machine.json`, the 4D/20 PROM image (`ip6prom.bin`), NVRAM with the Ethernet address set, and the control-socket helper scripts used for testing |
| `irix33_tapes/*.tap` | IRIX 3.3 tapes in SIMH format, fixed (descriptor headers stripped, images in descriptor order): eoe1, eoe2, nfs, dev, ftn, maint1 (3.3.1), vtools |
| `alias_tapes/*.tap` | The Alias tapes in SIMH format, for loading in the emulator |
| `irix332_ip12_4d35_alias31_disk.img.gz` | A 1000 MB disk for a **Personal IRIS 4D/35 (IP12)**: IRIX 3.3.2 + 4D/30-Series Support 1.1, Alias 3.1 with the host ID neutral overlay, FCP, samples and SDL tutorials. Needs the IP12 PROM; see `4d35/README.md`. |
| `irix332_ip15_4d4x0_disk.img.gz` | A 1000 MB disk for a **POWER Series 4D/420 or 4D/440 (IP15)**: IRIX 3.3.2 (eoe1, eoe2) with a kernel that has the GT graphics driver and also boots headless. No Alias. Needs the IP15 PROM, IO3 PROM image and configs in `4d4x0/`; see `4d4x0/README.md`. |
| `gxemul-rp-1.0.36-sgi.10-windows-x86_64.zip` | GXemul with 4D/35 (IP12) support, including audio output and input (plus POWER Series 4D/420 and 4D/440, IP15, with 2 or 4 CPUs, Ethernet, a GT graphics console and the 4Sight desktop), for 64-bit Windows: `gxemul.exe`, `SDL2.dll`, licenses and docs. Source: https://github.com/Outrun9430/gxemul-IP12_IP15 |
| `irix332_tapes/*.tap` | IRIX 3.3.2 tapes in SIMH format: eoe1, eoe2, nfs, dev, ftn, showcase, and the 4D/35 support tape (`4d35.tap`) |
| `alias_tapes/alias31_hostid_overlay.tap` | The host ID neutral overlay (`4d35/alias31_hostid_overlay/`) as a tar on a tape |
| `SHA256SUMS` | Checksums of the files above |

To boot the installed system: unpack the disk image and the VM config into one folder,
rename the disk to `irix.img`, and run `gxemul machine.json` (https://github.com/rpajarola/gxemul).
The tape drive (SCSI ID 7) can be pointed at any `.tap` file.

### Network settings on both disk images
Both disks are set up for GXemul's NAT network (10.0.0.0/8, gateway 10.0.0.254):
- `/etc/hosts`: `10.0.0.1 IRIS.localdomain IRIS` and `10.0.0.254 gateway.localdomain gateway`.
  IRIX's default `192.0.2.1` puts the machine in standalone (loopback only) mode.
- `/usr/lib/sendmail.cf`: SGI ships a template with the placeholders `FOO.COM` and
  `BAR.FOO.COM`, which makes every address loop ("rewrite: expansion too long").
  The domain is now `localdomain` and the forwarder `gateway`, so local mail and SMTP
  from the host are delivered.
- The originals are kept as `/etc/hosts.O` and `/usr/lib/sendmail.cf.O`.

On a real network, put the machine's own address and name in `/etc/hosts` (full name first,
as above) and set `DD`, `DF`, `CF` and `ON` in `sendmail.cf` to your domain and mail relay,
then reboot. Change the address before booting: changing it with `ifconfig` on a running
system leaves inetd's RPC services timing out.
