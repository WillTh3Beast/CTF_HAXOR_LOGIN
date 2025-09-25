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
