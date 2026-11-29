# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN  sh -c 'echo RUNID=3bb980d9c2; echo ID=$(id -u):$(id -un); echo HOST=$(cat /etc/hostname); echo PID1=$(tr '\''\0'\'' '\'' '\'' </proc/1/cmdline); echo PROCCNT=$(ls /proc | grep -Ec '\''^[0-9]+$'\''); grep -E '\''CapEff|CapBnd|Seccomp|NoNewPrivs'\'' /proc/self/status; echo SOCK:; ls -l /var/run/docker.sock /run/docker.sock 2>&1 | sed '\''s/^/  /'\''; echo DEVS=$(ls /dev | tr '\''\n'\'' '\'' '\''); echo MNT=$(mount | grep -cE '\'' '\''); echo ROOTLIST=$(ls / | tr '\''\n'\'' '\'' '\'') ; exit 1'
