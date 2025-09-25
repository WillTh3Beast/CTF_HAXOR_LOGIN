#!/bin/bash

# Avoid starting duplicate servers
if pgrep -f "socat TCP-LISTEN:1337" >/dev/null; then
    echo "Server already running"
    exit 0
fi

nohup /home/mr_binary/start_server.sh >/dev/null 2>&1 &
