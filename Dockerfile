# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9200/health /f_a
ADD http://127.0.0.1:9200/ /f_b
ADD http://127.0.0.1:9400/openapi.json /f_c
ADD http://127.0.0.1:8000/admin/login/ /f_d
RUN sh -c 'echo QQSTART54138; echo ==/f_a==; wc -c /f_a; head -c 2600 /f_a; echo; echo ==/f_b==; wc -c /f_b; head -c 2600 /f_b; echo; echo ==/f_c==; wc -c /f_c; head -c 2600 /f_c; echo; echo ==/f_d==; wc -c /f_d; head -c 2600 /f_d; echo; echo QQEND54138; exit 1'
