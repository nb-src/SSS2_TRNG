#!/usr/bin/env bash
set -euo pipefail

BOARD="xilinx@192.168.2.99"
REMOTE_DIR="/home/xilinx/jupyter_notebooks"
NOTEBOOK="experiments.ipynb"

# work relative to script dir
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

# sync in requested direction
case "${1:-}" in
    push)
        rsync -vct "$NOTEBOOK" "$BOARD:$REMOTE_DIR/$NOTEBOOK"
        ;;
    pull)
        rsync -vct "$BOARD:$REMOTE_DIR/$NOTEBOOK" "$NOTEBOOK"
        ;;
    *)
        echo "Usage: $0 {push|pull}"
        exit 1
        ;;
esac
