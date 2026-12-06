FROM alpine:latest

RUN apk add --no-cache curl ca-certificates tar \
    && ARCH=$(uname -m) \
    && if [ "$ARCH" = "x86_64" ]; then SB_ARCH="amd64"; elif [ "$ARCH" = "aarch64" ]; then SB_ARCH="arm64"; else SB_ARCH="amd64"; fi \
    && curl -sL "https://api.github.com/repos/SagerNet/sing-box/releases/latest" \
       | grep "browser_download_url.*linux-${SB_ARCH}.tar.gz" \
       | head -n 1 \
       | cut -d '"' -f 4 \
       | xargs -I {} curl -sL "{}" -o /tmp/sb.tar.gz \
    && tar -xzf /tmp/sb.tar.gz -C /tmp \
    && mv /tmp/sing-box-*/sing-box /usr/local/bin/sing-box \
    && chmod +x /usr/local/bin/sing-box \
    && rm -rf /tmp/sb.tar.gz /tmp/sing-box-*

COPY config.json /etc/sing-box/config.json

EXPOSE 8000

CMD ["/usr/local/bin/sing-box", "run", "-c", "/etc/sing-box/config.json"]
