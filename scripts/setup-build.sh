#! /bin/bash

set -e

if [ $# -ne 2 ]; then
  echo "Usage: $0 <build-dir> <qemu|rpi>"
  exit 1
fi

BUILD_DIR="$1"
TARGET="$2"

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
CONF_DIR="$BUILD_DIR/conf"

LAYERS_CONF="$ROOT_DIR/conf/layers.conf"
LOCAL_COMMON="$ROOT_DIR/conf/local.conf.common"
LOCAL_TARGET="$ROOT_DIR/conf/local.conf.$TARGET"

if [ ! -f "$LAYERS_CONF" ]; then
  echo "Missing layers.conf"
  exit 1
fi

if [ ! -f "$LOCAL_TARGET" ]; then
  echo "Unknown target '$TARGET'"
  exit 1
fi

mkdir -p "$CONF_DIR"

# ---------- bblayers.conf ----------
source "$LAYERS_CONF"

cat > "$CONF_DIR/bblayers.conf" <<EOF
# Generated automatically — DO NOT EDIT

BBLAYERS ?= " \\
$(for layer in $PROJECT_LAYERS; do
    echo "  \${TOPDIR}/../$layer \\"
done)
"
EOF

# ---------- local.conf ----------
cat > "$CONF_DIR/local.conf" <<EOF
# Generated automatically — DO NOT EDIT

$(cat "$LOCAL_COMMON")

$(cat "$LOCAL_TARGET")
EOF

echo "✔ build configured:"
echo "  - $CONF_DIR/bblayers.conf"
echo "  - $CONF_DIR/local.conf"
