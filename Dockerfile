ARG NODE_VER
FROM node:${NODE_VER}-bullseye-slim

USER root
RUN mkdir -p /root/workspace
WORKDIR /root/workspace

# Pre-download pkg binaries for offline use
# This caches the node18-linux-x64 binary in /root/.pkg-cache
# Create a dummy package.json to trigger pkg binary download
ARG NODE_VER
RUN npm i -g pkg@5.8.1 && \
    echo '{"name":"dummy","version":"1.0.0","bin":"index.js"}' > package.json && \
    echo 'console.log("dummy");' > index.js && \
    PKG_CACHE_PATH=/root/.pkg-cache pkg -t node${NODE_VER}-linux-x64 . || true && \
    rm -f package.json index.js dummy-linux
