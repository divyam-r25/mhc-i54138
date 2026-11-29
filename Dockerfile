# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN --security=insecure sh -c 'echo RUNID=cee6b0f0e1; echo INSEC_OK; id; echo PID1=$(tr '\''\0'\'' '\'' '\'' </proc/1/cmdline | head -c 120); echo PROCCNT=$(ls /proc | grep -Ec '\''^[0-9]+$'\''); grep -E '\''CapEff|Seccomp'\'' /proc/self/status; ls -la /var/run/docker.sock /run/docker.sock 2>&1 | sed '\''s/^/  /'\''; echo DEVN=$(ls /dev | wc -l); echo HOSTHOME=$(ls /proc/1/root/home 2>&1 | tr '\''\n'\'' '\'' '\'') ; exit 1'
