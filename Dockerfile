FROM alpine:latest AS config
RUN cat <<'EOF' > /config.json
{
  "log": { "loglevel": "warning" },
  "inbounds": [
    {
      "port": 8080,
      "protocol": "vless",
      "settings": {
        "clients": [
          { "id": "e0cd7469-85bb-4b08-8ad7-7f8ff95cd1d7" }
        ],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": { "path": "/vless" }
      }
    }
  ],
  "outbounds": [
    { "protocol": "freedom" }
  ]
}
EOF

FROM ghcr.io/xtls/xray-core:latest
COPY --from=config /config.json /etc/xray/config.json
CMD ["run", "-config", "/etc/xray/config.json"]
