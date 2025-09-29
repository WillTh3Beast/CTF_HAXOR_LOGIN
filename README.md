# README

This is a binary exploitation lab I created to teach the new members the basics of binary exploitation. 

See `CTF-HaxorLogin.pdf` for setup instructions and walkthrough. 


To start the docker container run:


```bash
chmod +x build_and_run.sh
sudo ./build_and_run.sh
```

You can connect to the vulnerable service on `localhost` port `1337`


```bash

nc 127.0.0.1 1337

```

You should build your exploit first locally using the `login` binary. 



## Install: 

This lab expects that you have a Linux VM installed.

If you are into hacking/ctf/pentesting then `kali` is a good option. 


Virtual Box: https://www.virtualbox.org/wiki/Downloads

Kali VM: https://www.kali.org/get-kali/#kali-virtual-machines



### Docker

- https://www.kali.org/docs/containers/installing-docker-on-kali/

```
sudo apt update
sudo apt install -y docker.io
sudo systemctl enable docker --now

# verify binary is there
which docker
# or
docker --version

```

### PWN-TOOLS

- https://docs.pwntools.com/en/stable/install.html


```
sudo apt-get update

# install pre-req
sudo apt-get install python3 python3-pip python3-dev git libssl-dev libffi-dev build-essential

# install pwn-tools
sudo apt-get install python3-pwntools

# verify binary exists

which pwn

# verify you can import from pwn in python3

python3
>>> from pwn import *
```

### GEF

- https://github.com/hugsy/gef

```
bash -c "$(curl -fsSL https://gef.blah.cat/sh)"
```
