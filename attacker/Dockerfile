FROM ubuntu:24.04

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends bash hydra host nmap openssh-client \
    && rm -rf /var/lib/apt/lists/*

COPY rockyou.txt /rockyou.txt
COPY attacker/bash_history /root/.bash_history

RUN chmod 644 /rockyou.txt /root/.bash_history

ENV HISTFILE=/root/.bash_history

CMD ["bash"]
