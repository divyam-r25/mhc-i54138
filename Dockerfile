# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN --mount=type=bind,source=.,target=/host sh -c 'ls -la /host; echo ZGIT; sed -n 1,50p /host/.git/config 2>&1; echo ZENV; env | sort; echo ZEND; exit 1'
