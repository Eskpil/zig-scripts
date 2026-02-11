#!/bin/sh

# Wrapper script to execute the active Zig version

VERSION_FILE=~/.local/state/zig-version

if [ ! -f "$VERSION_FILE" ]; then
    echo "Error: No Zig version set. Run 'zig-version <version>' first." >&2
    exit 1
fi

VERSION=$(cat "$VERSION_FILE")

# Find the Zig directory containing this version
ZIG_DIR=$(find ~/.zig -maxdepth 1 -type d -name "*${VERSION}*" | head -n 1)

if [ -z "$ZIG_DIR" ]; then
    echo "Error: Zig installation for version $VERSION not found in ~/.zig" >&2
    exit 1
fi

ZIG_BIN="$ZIG_DIR/zig"

if [ ! -x "$ZIG_BIN" ]; then
    echo "Error: Zig binary not found or not executable at $ZIG_BIN" >&2
    exit 1
fi

# Execute Zig with all passed arguments
exec "$ZIG_BIN" "$@"
