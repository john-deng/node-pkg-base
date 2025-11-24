FROM node:18-bullseye-slim

# Pre-download pkg binaries for offline use
# This caches the node18-linux-x64 binary in /root/.pkg-cache
RUN npm i -g pkg && npx pkg-fetch node18 linux x64