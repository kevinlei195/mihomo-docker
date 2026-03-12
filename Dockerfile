FROM busybox:1.36

# zashboard
ADD https://github.com/Zephyruso/zashboard/releases/download/v2.7.0/dist-no-fonts.zip /tmp/zashboard.zip
RUN unzip -q /tmp/zashboard.zip -d /var/www/html/ && rm /tmp/zashboard.zip

# supervisord golang
COPY --from=ochinchina/supervisord:latest /usr/local/bin/supervisord /usr/local/bin/supervisord

# mihomo
COPY --from=metacubex/mihomo:Alpha /mihomo /usr/local/bin/mihomo

COPY supervisord.conf /etc/supervisord.conf
COPY start.sh /usr/local/bin/start.sh
RUN chmod +x /usr/local/bin/start.sh

RUN mkdir -p /var/log /data

EXPOSE 80 9090 7891

CMD ["/usr/local/bin/supervisord", "-c", "/etc/supervisord.conf"]
