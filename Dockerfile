# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9200/health /f_a
ADD http://127.0.0.1:9200/ /f_b
ADD http://127.0.0.1:9400/openapi.json /f_c
ADD http://127.0.0.1:8000/admin/login/ /f_d
ADD http://127.0.0.1:9999/health /f_e
RUN sh -c "echo SZSTART; printf '/f_a='; wc -c < /f_a;  printf '/f_b='; wc -c < /f_b;  printf '/f_c='; wc -c < /f_c;  printf '/f_d='; wc -c < /f_d;  printf '/f_e='; wc -c < /f_e;  echo SZEND; exit 1"
