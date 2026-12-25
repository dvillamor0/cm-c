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

RUN printf '%s\n' \
    'server {' \
    '    listen 80;' \
    '    server_name _;' \
    '    return 301 https://$host$request_uri;' \
    '}' \
    'server {' \
    '    listen 443 ssl;' \
    '    server_name _;' \
    '    ssl_certificate /etc/nginx/ssl/mainsail.crt;' \
    '    ssl_certificate_key /etc/nginx/ssl/mainsail.key;' \
    '    ssl_protocols TLSv1.2 TLSv1.3;' \
    '    ssl_ciphers HIGH:!aNULL:!MD5;' \
    '    root /usr/share/nginx/html;' \
    '    index index.html;' \
    '    location / {' \
    '        try_files $uri $uri/ /index.html;' \
    '    }' \
    '    location /websocket {' \
    '        proxy_pass http://127.0.0.1:7125;' \
    '        proxy_http_version 1.1;' \
    '        proxy_set_header Upgrade $http_upgrade;' \
    '        proxy_set_header Connection "upgrade";' \
    '        proxy_set_header Host $http_host;' \
    '        proxy_set_header X-Forwarded-Proto $scheme;' \
    '        proxy_read_timeout 86400;' \
    '    }' \
    '    location ~ ^/(printer|api|access|machine|server)/ {' \
    '        proxy_pass http://127.0.0.1:7125$request_uri;' \
    '        proxy_set_header Host $http_host;' \
    '        proxy_set_header X-Real-IP $remote_addr;' \
    '        proxy_set_header X-Forwarded-Proto $scheme;' \
    '    }' \
    '}' > /etc/nginx/conf.d/default.conf

EXPOSE 80 443
