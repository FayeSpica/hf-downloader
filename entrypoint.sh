#!/bin/bash
set -e

if [ $# -gt 0 ]; then
    echo "Running: huggingface-cli download $@"
    hf download "$@"
    echo "Download completed."
fi

echo "Container will keep running. Press Ctrl+C to stop."
tail -f /dev/null
