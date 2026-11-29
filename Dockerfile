# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD file:///etc/passwd /l1
ADD ../../etc/passwd /l2
ADD /etc/passwd /l3
RUN echo ZADD; echo L1:; grep -c mars /l1 2>&1; head -1 /l1 2>&1; echo L2:; head -1 /l2 2>&1; echo L3:; head -1 /l3 2>&1; echo EOFZ; exit 1
