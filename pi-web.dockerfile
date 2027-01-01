# syntax=docker/dockerfile:1
# Must build for the target platform: Next.js SWC and sharp select platform-specific
# optional packages at npm install time.
FROM node:24-slim AS build

ARG PI_WEB_VERSION=latest
RUN mkdir -p /out/opt/pi-web /out/usr/local/bin \
    && npm install --no-audit --no-fund --omit=dev --prefix /out/opt/pi-web "@agegr/pi-web@${PI_WEB_VERSION}" \
    && node_arch="$(node -p process.arch)" \
    && test -d "/out/opt/pi-web/node_modules/@next/swc-linux-${node_arch}-gnu" \
    && test -d "/out/opt/pi-web/node_modules/@img/sharp-linux-${node_arch}" \
    && ln -s /opt/pi-web/node_modules/.bin/pi-web /out/usr/local/bin/pi-web

FROM scratch
COPY --from=build /out/ /
