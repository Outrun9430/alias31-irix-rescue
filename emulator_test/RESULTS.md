# Alias 3.1: emulator test results

Tested 2026-11-30 in GXemul (rpajarola fork, release 1.0.36) as an SGI Personal IRIS 4D/20
(IP6) with a real 4D1-3.1 Rev C PROM, a 1000 MB SCSI disk, the SGI QIC-150 tape drive, and the
GR1 graphics board shown over VNC.

## 1. IRIX install from the unix-haters 3.3 tape set
* The set (`33_tape_images.rar`) is **IRIX 3.3 + 3.3.1 (maint1)**. Its "3.3.2-maint2" folder
  only holds an unrelated IRIX 4.0.1 `kermit.script`, so 3.3.2 could not be installed.
* Two fixes were needed, both applied by `../emulator/prep_irix33_tapes.py`:
  1. **Product descriptor header**: the 13-byte `pd001V530P00\0` was stripped, as the wiki
     describes. inst then read every descriptor ("eoe1 4D1-3.3 Execution Only Environment").
  2. **Image order on tape**: the files distcp extracted don't record their tape order. Each
     image record in a 3.3 descriptor has a 16-bit order number after its description (eoe1:
     sw=10, man=15; maint1: eoe1_sw=10, eoe1_man=15, eoe2_sw=20, dev_sw=40 … slip_sw=610).
     The images must be on tape in ascending order of that number. A SCSI trace of inst
     confirmed it: inst spaces straight to tape file 4 for the lowest-numbered image.
     Alphabetical or descriptor-listing order fails with "Trouble getting data for /.cshrc".
* With both fixes, eoe1, eoe2 and maint1 installed with no errors. The system boots to the
  4Sight login, and `uname -a` reports `IRIX IRIS 3.3.1 08201206 IP6`.

## 2. Alias 3.1 install with its own installer
Run on the serial console: `mt rew; tar xvf /dev/tape loadtape; csh ./loadtape`
(automatic mode). Full transcript: `loadtape_session.log`.
* loadtape warned that IRIX 3.3.1 is not 3.3.2 and was told to continue.
* Its tape check found `quickmodel` as the first file of tape file 2, so the tape was valid.
* It read all five tape files: the main tree (fsf 2), Samples (fsf 3), FCP (fsf 4), and the
  workspace files, libvfr_s, quickmodel, quickpaint and kermit (fsf 1).
* It created the `dist` and `a3demo` accounts, configured the gpib daemon in
  /etc/services and inetd.conf, and printed **"Installation of ALIAS V3.1 is complete"**.
* Its only error: `mv: /usr/catman/u_man/cat1: No such file or directory`, when installing
  the kermit man page. That IRIX man-page directory didn't exist because the user manual
  pages weren't installed. This is not a tape problem.
* It printed this machine's license request code, `87978558229343` (`getid` prints the
  same).

## 3. Byte-for-byte verification inside IRIX
IRIX's own `sum` was run on every installed file (`irix_sysv_checksums.txt`) and compared with
the same SysV checksum of the files extracted on Linux:
**663 of 663 files match** (586 in /usr/alias3.1, 53 Samples, 24 FCP). These are all of the
regular files on the three image tapes. The 2 symlinks were also created.

## 4. Running the programs
| Program | Result |
|---|---|
| QuickModel (`/usr/sbin/quickmodel`) | Runs. A sphere was modeled and rendered with shading (screenshot 06). |
| QuickPaint (`/usr/sbin/quickpaint`) | Runs. Paints brush strokes (screenshot 08). |
| Full Color Publisher (`/usr/fcc/fcp/fcp`) | Runs full screen and loads the PoolBalls demo image, with its demo-copy red X (screenshot 10). |
| a3demo desktop | The Alias WorkSpace with the alias3, paint, scan, alias_print, quickmodel and quickpaint icons from the tape's workspace and filetype files (screenshot 09). |
| `alias3` and 37 other programs in `/usr/alias/bin` | Start, then stop at the license check: `No encrypted string appropriate for 'IRIS' in /usr/alias/sys/install/en` (`alias_bin_probe.txt`). |
| `getid`, `get_alias_variable`, `renderit`, `fpaste`, `acquire`, `record`, `psplotf`, `qm_to_wire`, `v242_to_v3sdl` | Run and print usage, output, or an error about missing input or devices. |
| `fqp` | Segmentation fault, even with `-u` (usage). Its checksum matches the tape, so this is not transfer damage. The likely cause is that it was built for IRIX 3.3.2, but this is unconfirmed. |

## 5. SDL tutorial tape (added 2026-12-02)
Installed as `a3demo` into `/usr/a3demo/user_data/Tutorials` with
`mt rew; tar xvof /dev/tape`. All **22 of 22 files** match the archive by IRIX `sum`.
The `o` flag is needed: without it, IRIX 3.3's tar gives the new `Tutorials` folder the
tape's original owner (uid 78), and a3demo then can't create the subfolders.
The SDL scripts themselves need the licensed Alias renderer, so they were not run.

## Limits
* The full Alias 3.1 modeler, renderer and paint programs can't be tested without the
  per-machine license string (`sys/install/en`) that Alias Assist issued.
* Tested on IRIX 3.3.1, not the 3.3.2 Alias required.
* After QuickPaint quit, the 4Sight window server once stopped reading input. Killing
  news_server from the serial console restarted the login screen. This is probably an
  emulator or OS issue, not an Alias one.
