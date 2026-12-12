#!/bin/bash

URL="http://localhost:30499"

if curl -s -f "$URL" > /dev/null; then
    echo "Application Status: HEALTHY"
else
    echo "Application Status: DOWN"
    exit 1
fi
