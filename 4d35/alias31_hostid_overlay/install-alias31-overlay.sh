#!/bin/sh
# Run as root on the SGI. All four arguments must be absolute paths.
#
# Written for the IRIX 3.3 Bourne shell, which has no "!" negation and runs
# redirected loops in a subshell. So: no "if ! cmd", no shell functions, and
# checksums are compared as whole files with cmp.
if test $# -ne 4; then
    echo "Usage: sh install-alias31-overlay.sh OVERLAY.tar ORIGINAL.sums PATCHED.sums BACKUP.tar" >&2
    exit 2
fi
overlay=$1
original_sums=$2
patched_sums=$3
backup=$4

case "$overlay:$original_sums:$patched_sums:$backup" in
    /*:/*:/*:/*) ;;
    *) echo "Use absolute paths for all arguments" >&2; exit 2 ;;
esac
for input in "$overlay" "$original_sums" "$patched_sums"; do
    if test -r "$input"; then :; else
        echo "Cannot read $input" >&2
        exit 1
    fi
done
for input in "$original_sums" "$patched_sums"; do
    count=`wc -l < "$input"`
    if test $count -ne 37; then
        echo "Expected 37 checksum entries in $input, found $count" >&2
        exit 1
    fi
done
if test -f "$backup"; then
    echo "Backup already exists: $backup" >&2
    exit 1
fi
cd /usr/alias || exit 1
current=/usr/tmp/alias31-sums.$$

# Check the 37 installed binaries before changing anything.
sum `cut -d" " -f3 "$original_sums"` > $current 2>&1
if cmp -s $current "$original_sums"; then :; else
    diff $current "$original_sums" >&2
    rm -f $current
    echo "Installed Alias files differ from the rescue archive; nothing was changed." >&2
    exit 1
fi

if tar cf "$backup" bin; then :; else
    rm -f $current "$backup"
    echo "Backup failed; nothing was changed." >&2
    exit 1
fi

installed=no
if tar xf "$overlay"; then
    sum `cut -d" " -f3 "$patched_sums"` > $current 2>&1
    if cmp -s $current "$patched_sums"; then
        installed=yes
    else
        diff $current "$patched_sums" >&2
    fi
fi
rm -f $current
if test $installed = yes; then
    echo "Overlay installed and all 37 patched files verified. Backup: $backup"
    exit 0
fi
echo "Install or verification failed; restoring original bin directory." >&2
tar xf "$backup"
exit 1
