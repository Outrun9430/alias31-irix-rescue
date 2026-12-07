# Alias 3.1 host ID neutral overlay

This overlay changes three Alias 3.1 MIPS ECOFF security routine entries in 37 executables from the supplied `alias31-irix-rescue-main.zip`. The first marks the license state ready, the second skips the host-bound setup, and the feature check returns success for every requested feature. `getid` and the original rescue archive are unchanged. This **replaces the earlier overlay** that changed only the feature check; that version still failed in the emulator.

**Scope:** These files are for the exact Alias 3.1 binaries in that rescue archive. The installer refuses an SGI installation whose 37 original files have different IRIX `sum` values. It cannot safely patch a different Alias build. The check is weaker than SHA-256, so compare against the included SHA-256 manifest on a modern computer when possible.

## Install on the SGI

Copy these four files to absolute paths accessible on the SGI:

- `alias31-hostid-neutral-overlay.tar`
- `alias31-original-sysv-sums.txt`
- `alias31-patched-sysv-sums.txt`
- `install-alias31-overlay.sh`

Log in as root and run, changing `/mnt/patch` and `/mnt/backup` to your paths:

```sh
sh /mnt/patch/install-alias31-overlay.sh \
  /mnt/patch/alias31-hostid-neutral-overlay.tar \
  /mnt/patch/alias31-original-sysv-sums.txt \
  /mnt/patch/alias31-patched-sysv-sums.txt \
  /mnt/backup/alias31-bin-before-patch.tar
```

Keep the backup on another disk or medium. The script checks the installed binaries, backs up the whole `/usr/alias/bin` directory, extracts the 37 patched binaries with executable mode, and checks their IRIX `sum` values. If the install or post-install check fails, it attempts to restore the backup. To restore manually, run `cd /usr/alias` and `tar xvf /mnt/backup/alias31-bin-before-patch.tar`.

After installation, run Alias in its normal graphical session and open a **copy** of one legacy file. Also test the renderer if your workflow uses it. The original `getid` still reports the machine's real ID.

## Verification and limits

- Each of the 37 original binaries matched the rescue archive's SHA-256 manifest.
- All 37 original IRIX `sum` values matched the archive's recorded emulator checksums.
- Each output file differs only within three checked routine entries (12, 16, and 8 bytes). The feature-check entry returns success; the first setup marks the state ready; the second setup returns without checking the host-bound license.
- The ustar overlay was extracted again and all 37 patched SHA-256 hashes matched `alias31-hostid-neutral-manifest.json`.
- The overlay archive SHA-256 is `5e3a030dc655ccfb3498c0de0c8afe8c2cfe90d66f9c33d9a79e7650873a63c3`.
- The installer was run with IRIX 3.3.1's `/bin/sh` on an emulated Personal IRIS 4D/20 (GXemul), reading the four files from `downloads/alias_tapes/alias31_hostid_overlay.tap`. It checked the 37 originals, backed up `/usr/alias/bin` (53 entries), installed the overlay, verified the 37 patched `sum` values and exited 0. A repeat run against the patched binaries refused, exited 1 and created no backup. An earlier version of the script used `if ! ...`, which the IRIX 3.3 shell does not support: it printed `!: not found` and reported success without installing anything. If you used that version, check `sum /usr/alias/bin/alias3` (patched: `47756 12009`).
- Copy the text files to the SGI with LF line endings. The repository's `.gitattributes` keeps them that way even in a Windows checkout.
- In GXemul 1.0.36, the supplied Personal IRIS 4D/20 image booted IRIX 3.3.1 with the empty `sys/install/en`. `getid` still printed `87978558229343`. The unpatched renderer printed the license error. With this overlay, Alias opened its graphical interface under `a3demo`, responded to the **Model** menu, and exited normally. The renderer no longer printed a license error, but no render job was tested. All 37 installed files matched the patched IRIX `sum` list. Screenshots: `03-alias-launch.png`, `04-alias-modeling-view.png`, and `05-final-overlay-alias.png`.
- A native Alias 3.1 image file from the supplied installation, `/usr/alias3.1/Image/bars_645_486.pix`, was copied into `a3demo`'s image directory on the emulated guest and opened with Alias DesignPaint's **File → retrieve → Load** command. The color bars rendered correctly; see `07-alias-pix-open-success.png`. The exact test input is included as `sample-bars_645_486.pix`. This is a successful image-file open test, not a wire-model test.
- A Power Series SGI, IRIX 3.3.2, actual legacy Alias wire models, and model save/reopen remain untested. The supplied archive has no native Alias wire model for an open/save test.

`build_alias31_overlay.mjs` is the reproducible builder. Extract the original ZIP so that `MANIFEST.sha256`, `emulator_test/alias_bin_probe.txt`, and `extracted/03_alias3.1/bin` are under one directory, then run `node build_alias31_overlay.mjs THAT_DIRECTORY OUTPUT_DIRECTORY` on a modern computer. The builder checks source hashes and the exact code signature before writing the overlay.
