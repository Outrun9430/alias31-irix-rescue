# Testing Alias 3.1 in GXemul (Personal IRIS 4D/20, IRIX 3.3.2)

Emulator: https://github.com/rpajarola/gxemul (builds cleanly with `./configure && make`).
Its IRIX 3.3.2 guide is `doc/machine_sgi_ip6.html`.

## Files here
* `alias31_software.tap`: the Alias 3.1 software tape (5 tar files + end of tape) in SIMH
  `.tap` format, with 512-byte records and byte pairs swapped like a real SGI QIC-150 drive.
  It was made with `mktape.py` (the script from the gxemul docs) and round-trip checked
  against the tape images.
* `alias31_sdl_tutorials.tap`: the SDL tutorial tape, made the same way.
* `machine.json`: the emulator's IRIX 3.3.2 install configuration.

## IRIX tapes (built from unix-haters wiki `33_tape_images.rar`)
`prep_irix33_tapes.py` builds the tapes, and they are saved in `/home/user/irix33_taps/`
(not in the zip, 248 MB): eoe1, eoe2, nfs, dev (IDO), ftn, maint1 (3.3.1 update), vtools.
* Every product descriptor had the `pd001V530P00\0` header from IRIX 5.3 distcp. It was
  stripped, as the wiki describes.
* Images are placed in ascending order of the order number in each image's descriptor
  record (eoe1: sw=10, man=15). That is how inst positions the tape, which was confirmed
  in the emulator.
* eoe2 had no sa/mr in the set, so 16 KB placeholders keep the file positions.
* The set is **IRIX 3.3 + 3.3.1 (maint1)**, not 3.3.2. The "3.3.2-maint2" folder holds only
  an unrelated IRIX 4.0.1 kermit.script. loadtape only warns about a non-3.3.2 OS and asks
  whether to continue: answer yes.
* Not used: `fortran77-3.5.1` (IRIX 4.x-era product), `4D35-support` (4D/35 machine only).
* eoe1's `sa` tape directory has sash.IP6, fx.IP6, ide.IP6 and the miniroot.

## Also needed
1. `ip6prom.bin`: a 512 KB dump of a 4D/20 or 4D/25 PROM (tested: 4D1-3.1 Rev C).
2. An empty disk: `dd if=/dev/zero of=irix.img bs=1024k count=0 seek=1000`

The tested run is written up in `../emulator_test/RESULTS.md`.

Install order: eoe1, eoe2, then optionally nfs, dev, ftn, vtools, then maint1 last.

## Steps
1. Install IRIX 3.3.2 by following the gxemul doc (eaddr, fx, Install System Software,
   eoe1 → eoe2).
2. Log in as root, open a Shell, and load the Alias tape (Media → Load… →
   `alias31_software.tap`, or `media load scsi7 alias31_software.tap` in the debugger).
3. Extract and run the installer exactly as the 1991 instructions intended:

       cd /usr/tmp
       mt -t /dev/nrtape rew
       tar xvf /dev/tape loadtape
       csh ./loadtape

   loadtape must run as root and checks for IRIX 3.3.2. Pick automatic mode. It creates the
   `dist` (owner) and `a3demo` (demo) accounts, installs to `/<fs>/alias3.1` and links it as
   `/usr/alias`. It then installs the Samples (tape file 4) and Full Color Publisher
   (tape file 5).
4. Things to test after the install:
   * Log in as `a3demo`. Its .cshrc/.login set up the Alias environment.
   * `/usr/alias/bin/alias3`: expect it to stop at the license check (`sys/install/en`
     is empty on the tape, and Alias issued a license key per machine ID).
     To get past it, install the host ID neutral overlay; see
     `4d35/alias31_hostid_overlay/README.md`.
   * Tools to try without the GUI: `renderer`, `wireframer`, `fstats`, `pixdiff`,
     `convert`, `iges_info`.
   * `/usr/fcc/fcp/fcp` (FCP demo) and `quickmodel` / `quickpaint`.
   * Tutorials: load `alias31_sdl_tutorials.tap`, then as a3demo run
     `cd ~; tar xvf /dev/tape` (it unpacks to `user_data/Tutorials`).
