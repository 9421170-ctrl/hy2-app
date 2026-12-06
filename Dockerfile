FROM alpine:latest

RUN apk add --no-cache curl openssl ca-certificates \
    && curl -L -o /usr/local/bin/hysteria https://download.hysteria.network/app/latest/hysteria-linux-amd64 \
    && chmod +x /usr/local/bin/hysteria \
    && mkdir -p /etc/hysteria \
    && openssl req -x509 -nodes -newkey ec:<(openssl ecparam -name prime256v1) \
       -keyout /etc/hysteria/server.key -out /etc/hysteria/server.crt \
       -subj "/CN=bing.com" -days 3650

COPY config.yaml /etc/hysteria/config.yaml

EXPOSE 8443/udp

CMD ["/usr/local/bin/hysteria", "server", "-c", "/etc/hysteria/config.yaml"]
