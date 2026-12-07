#!/bin/sh
# Run as root on the SGI. All three arguments must be absolute paths.
if test "$#" -ne 4; then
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
    if test ! -r "$input"; then
        echo "Cannot read $input" >&2
        exit 1
    fi
done
if test -f "$backup"; then
    echo "Backup already exists: $backup" >&2
    exit 1
fi
cd /usr/alias || exit 1

verify_sums() {
    count=0
    while read wanted_sum wanted_blocks filename; do
        count=`expr "$count" + 1`
        set -- `sum "$filename"`
        if test "$1" != "$wanted_sum" || test "$2" != "$wanted_blocks"; then
            echo "Checksum mismatch: $filename" >&2
            return 1
        fi
    done < "$1"
    if test "$count" -ne 37; then
        echo "Expected 37 checksum entries, found $count" >&2
        return 1
    fi
    return 0
}

if ! verify_sums "$original_sums"; then
    echo "Installed Alias files differ from the rescue archive; nothing was changed." >&2
    exit 1
fi
if ! tar cvf "$backup" bin; then
    echo "Backup failed; nothing was changed." >&2
    exit 1
fi
if ! tar xvf "$overlay" || ! verify_sums "$patched_sums"; then
    echo "Install or verification failed; restoring original bin directory." >&2
    tar xvf "$backup"
    exit 1
fi
echo "Overlay installed and all 37 patched files verified. Backup: $backup"
