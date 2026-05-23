#!/bin/bash

BINARY=${BINARY:-app}

if [ ! -f "./$BINARY" ]; then
    echo "Error: binary '$BINARY' not found in $(pwd)"
    exit 1
fi

chmod +x "./$BINARY"

echo "Starting $BINARY..."

exec "./$BINARY"
