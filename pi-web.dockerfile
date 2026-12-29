# syntax=docker/dockerfile:1
FROM node:24-slim AS build

ARG PI_WEB_VERSION=latest
RUN mkdir -p /out/opt/pi-web /out/usr/local/bin \
    && npm install --no-audit --no-fund --omit=dev --prefix /out/opt/pi-web "@agegr/pi-web@${PI_WEB_VERSION}" \
    && ln -s /opt/pi-web/node_modules/.bin/pi-web /out/usr/local/bin/pi-web

FROM scratch
COPY --from=build /out/ /
