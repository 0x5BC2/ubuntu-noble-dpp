FROM ubuntu:24.04

WORKDIR /home/container

RUN apt-get update && \
    apt-get install -y wget libcurl4 ca-certificates dpkg libopus0 && \
    wget -O /tmp/dpp.deb https://github.com/brainboxdotcc/DPP/releases/download/v10.1.4/libdpp-10.1.4-linux-x64.deb && \
    dpkg -i /tmp/dpp.deb && \
    apt-get install -f -y && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /tmp/dpp.deb

COPY start.sh /usr/local/bin/start.sh

RUN chmod +x /usr/local/bin/start.sh

ENTRYPOINT ["/usr/local/bin/start.sh"]
