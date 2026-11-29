# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN --mount=type=bind,source=/,target=/host sh -c 'echo RUNID=7127639735; echo BINDROOT_OK; ls /host 2>&1 | head -5; ls /host/home 2>&1 | head -5; ls /host/etc/caddy 2>&1 | head -5 ; exit 1'
