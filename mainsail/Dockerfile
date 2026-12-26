FROM docker.io/library/nginx:alpine

ARG REPO_HOST=github.com
ARG RELEASE_PATH=mainsail-crew/mainsail/releases/latest/download/mainsail.zip

RUN apk add --no-cache curl unzip openssl && \
    mkdir -p /usr/share/nginx/html /etc/nginx/ssl && \
    curl -sSL "https://${REPO_HOST}/${RELEASE_PATH}" -o /tmp/mainsail.zip && \
    unzip -o /tmp/mainsail.zip -d /usr/share/nginx/html && \
    rm -f /tmp/mainsail.zip && \
    openssl req -x509 -nodes -days 3650 -newkey rsa:2048 \
      -keyout /etc/nginx/ssl/mainsail.key \
      -out /etc/nginx/ssl/mainsail.crt \
      -subj "/C=CO/ST=Bogota/L=Bogota/O=DIY-CNC/CN=starfive.local" && \
    apk del curl unzip openssl

COPY default.conf /etc/nginx/conf.d/default.conf

EXPOSE 80 443
