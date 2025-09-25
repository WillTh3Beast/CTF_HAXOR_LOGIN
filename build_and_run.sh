#!/bin/bash

docker build -t challenge . 

docker run -it --rm -p 1337:1337 --name my_challenge challenge

echo "check if the container closed"

docker ps -a

echo "If still running run:"
echo "$ docker stop <ID> ; docker rm <ID>"

