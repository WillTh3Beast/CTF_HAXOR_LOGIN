#!/bin/bash

PROGRAM="/home/mr_binary/login"
while true; do
        socat TCP-LISTEN:1337,reuseaddr,fork EXEC:"$PROGRAM",pty,raw,echo=0
        sleep 1
done

