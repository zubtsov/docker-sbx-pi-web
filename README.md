# docker-sbx-pi-web

Docker Sandbox Kit v3 `kind: mixin` that pre-installs [`@agegr/pi-web`](https://github.com/agegr/pi-web) into `/opt/pi-web` and exposes `pi-web` on `/usr/local/bin/pi-web`, eliminating first-boot `npm install` latency.

Published OCI artifact: `ghcr.io/zubtsov/sbx-pi-web:latest`

## Usage

### With `sbx` directly

```bash
sbx settings set kit.allowedSources '["docker.io/","dhi.io/","ghcr.io/zubtsov/"]'
sbx run docker.io/sbx/pi:latest --kit ghcr.io/zubtsov/sbx-pi-web:latest .
```

### Inside a `kind: set` kit (e.g. `docker-sbx-my-pi`)

```yaml
kits:
  - ref: docker.io/sbx/pi:latest
  - ref: ghcr.io/zubtsov/sbx-pi-web:latest
```

### Launch `pi-web` inside the sandbox

```bash
sbx exec <sandbox> env PI_WEB_HOSTNAME=0.0.0.0 PORT=30141 PI_WEB_NO_OPEN=1 pi-web --port 30141 --hostname 0.0.0.0 --no-open
sbx port publish <sandbox> 30141:30141/tcp4
```

## Validate & build locally

```bash
sbx kit validate .
docker buildx build . -f ./pi-web.yaml -t ghcr.io/zubtsov/sbx-pi-web:latest --push
```

## License

MIT — see [LICENSE](LICENSE).
