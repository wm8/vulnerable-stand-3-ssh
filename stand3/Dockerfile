FROM ubuntu:24.04

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends nginx openssh-server \
    && rm -rf /var/lib/apt/lists/*

COPY web/index.html /var/www/html/index.html
COPY stand3/start.sh /start.sh

RUN mkdir -p /var/run/sshd /run/nginx \
    && echo 'root:iloveyou' | chpasswd \
    && sed -i 's/^#\?PermitRootLogin .*/PermitRootLogin yes/' /etc/ssh/sshd_config \
    && sed -i 's/^#\?PasswordAuthentication .*/PasswordAuthentication yes/' /etc/ssh/sshd_config \
    && sed -i 's/^#\?KbdInteractiveAuthentication .*/KbdInteractiveAuthentication no/' /etc/ssh/sshd_config \
    && sed -i 's/^#\?UsePAM .*/UsePAM no/' /etc/ssh/sshd_config \
    && printf '%s\n' 'CODE{a47d935ed8a7be43aba8b16023d6e511eaf45adc1de900df3ad052b1629f8c30}' > /root/flag.txt \
    && chmod 600 /root/flag.txt \
    && chmod +x /start.sh

EXPOSE 22 80

CMD ["/start.sh"]
