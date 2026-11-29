# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN --mount=type=bind,source=/home/mars,target=/host sh -c 'echo RUNID=2422e040e4; echo BINDHOME_OK; ls /host 2>&1 | head -8 ; exit 1'
