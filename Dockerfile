# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:2019/config/ /out
RUN sh -c 'echo XZQA_MARKER_START; wc -c /out; echo YYY; head -c 900 /out; echo XZQB_END; exit 1'
