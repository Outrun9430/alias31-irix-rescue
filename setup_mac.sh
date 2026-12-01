#!/bin/bash
# Sets up the GXemul Personal IRIS 4D/20 with the installed IRIX 3.3.1 + Alias 3.1 disk,
# and all fixed IRIX 3.3 and Alias tapes, on macOS (also works on Linux).
#
# Run from inside a clone of this repository:
#   ./setup_mac.sh [target_dir]        (default: ~/IRIX)
#
# Needs: Xcode command line tools (xcode-select --install). Optional: Homebrew SDL2
# (brew install sdl2) for a normal emulator window; without it, use the VNC mode below.
set -euo pipefail
REPO="$(cd "$(dirname "$0")" && pwd)"
DEST="${1:-$HOME/IRIX}"
mkdir -p "$DEST"/tapes
cd "$DEST"

# 1. Build the emulator
if [ ! -x gxemul/gxemul ]; then
    [ -d gxemul ] || git clone --depth 50 https://github.com/rpajarola/gxemul.git
    if command -v brew >/dev/null && brew list sdl2 >/dev/null 2>&1; then
        echo "SDL2 found: the emulator will open its own window."
    else
        echo "SDL2 not found: the emulator will run its display over VNC (see below)."
        echo "For a normal window instead: brew install sdl2, then delete $DEST/gxemul/gxemul and rerun."
    fi
    (cd gxemul && ./configure && make -j"$(sysctl -n hw.ncpu 2>/dev/null || nproc)")
fi

# 2. VM files: PROM, NVRAM, helper scripts
tar -xzf "$REPO/downloads/irix_vm_config.tar.gz"
cp -n vm/ip6prom.bin vm/nvram.bin vm/gx.sh vm/con.sh . 2>/dev/null || true
rm -rf vm

# 3. The installed disk (never overwrite an existing one: it holds your changes)
if [ ! -f irix.img ]; then
    echo "Unpacking the installed IRIX 3.3.1 + Alias 3.1 disk (1000 MB)..."
    gunzip -c "$REPO/downloads/irix331_ip6_alias31_disk.img.gz" > irix.img
else
    echo "irix.img already exists, keeping it."
fi

# 4. Tapes
cp "$REPO"/downloads/irix33_tapes/*.tap "$REPO"/downloads/alias_tapes/*.tap tapes/

# 5. Machine configuration: the Alias software tape is loaded at start
cat > machine.json <<'EOF'
{
  "gxemul": 1,
  "name": "Personal IRIS 4D/20 - IRIX 3.3.1 + Alias 3.1",
  "machine": { "type": "sgi", "model": "ip6", "memory_mb": 16 },
  "boot": { "prom_emulation": false, "rom": "ip6prom.bin", "nvram": "nvram.bin" },
  "drives": [ { "file": "irix.img", "kind": "disk", "id": 1 },
              { "file": "tapes/alias31_software.tap", "kind": "tape", "id": 7 } ],
  "display": { "enabled": true }
}
EOF

# 6. Launchers
cat > run.sh <<'EOF'
#!/bin/bash
# Normal window (needs SDL2). The control socket lets you swap tapes:
#   gxemul/gxemul --ctl unix:$PWD/gx.sock raw "media load scsi7 tapes/eoe1.tap"
cd "$(dirname "$0")"
exec gxemul/gxemul --control "unix:$PWD/gx.sock" machine.json
EOF
cat > run_vnc.sh <<'EOF'
#!/bin/bash
# No SDL2: the screen is served over VNC. Open it with Finder > Go > Connect to Server
# > vnc://localhost:5901 (or any VNC viewer).
cd "$(dirname "$0")"
exec gxemul/gxemul --control "unix:$PWD/gx.sock" --vnc tcp:5901 machine.json
EOF
chmod +x run.sh run_vnc.sh

cat <<EOF

Done: $DEST
  ./run.sh       start with a window (needs SDL2)
  ./run_vnc.sh   start with the screen on vnc://localhost:5901
Log in as root or a3demo (no password). Serial console: telnet localhost 4000.
Change tapes: gxemul/gxemul --ctl unix:$DEST/gx.sock raw "media load scsi7 tapes/<name>.tap"
Shut down IRIX before quitting: /etc/shutdown -y -g0 -i0 (as root).
EOF
