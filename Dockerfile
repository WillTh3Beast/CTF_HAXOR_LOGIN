FROM ubuntu:latest
ENV DEBIAN_FRONTEND=noninteractive

RUN useradd -m -s /bin/bash mr_binary && \
    echo "mr_binary:youwillnevereverguessthispassword" | chpasswd

RUN apt-get update && apt-get install -y \
    socat \
    cron \
    bash \
    binutils \
    findutils \
    coreutils \
    openssl \
    passwd \
    grep \
    strace \
    lld \
    less \
    sudo \
    util-linux \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

COPY ./challenge /home/mr_binary/
RUN chown -R mr_binary:mr_binary /home/mr_binary

RUN chmod +x /home/mr_binary/login
RUN chmod +x /home/mr_binary/start_server.sh 
RUN chmod +x /home/mr_binary/run.sh

RUN chown root:root /home/mr_binary/flag_in_here/run_me.exe && \
    chmod 4755 /home/mr_binary/flag_in_here/run_me.exe && \
    chmod u+s /home/mr_binary/flag_in_here/run_me.exe

RUN echo "* * * * * mr_binary /home/mr_binary/run.sh >> /var/log/server.log 2>&1" > /etc/cron.d/server-cron && \
    chmod 0644 /etc/cron.d/server-cron

RUN touch /var/log/server.log && chown mr_binary:mr_binary /var/log/server.log

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 1337

ENTRYPOINT ["/entrypoint.sh"]
CMD ["/bin/bash"]

