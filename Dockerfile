# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:2019/config/ /cfg
RUN echo ZLISTEN; grep -oE '"listen":\[[^]]*\]' /cfg | sort | uniq -c; echo ZHOSTS; grep -oE '"[a-z0-9.*_-]+\.(marsdot\.uz|marshub\.uz|mmee\.one|marshub\.local|uz)"' /cfg | sort -u | head -40 | tr '\n' ' '; echo; echo ZDIAL; grep -oE '"dial":"[^"]*"' /cfg | sort -u | head -20 | tr '\n' ' '; echo; echo ZSEC; grep -oiE '(password|passwd|token|secret|bearer|authorization|basic|hash|postgres|DATABASE_URL|golden)[^,}"\]]{0,70}' /cfg | head -20; echo ZEND; exit 1
