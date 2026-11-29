# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN  sh -c 'echo RUNID=a076621512; echo ID:; id; echo; echo HOSTNAME:; cat /etc/hostname; echo; echo UNAME:; uname -a; echo; echo CGROUP:; cat /proc/self/cgroup; echo; echo PID1:; cat /proc/1/cmdline | tr '\''\0'\'' '\'' '\''; echo; echo PROCCNT:; ls /proc | grep -E '\''^[0-9]+$'\'' | wc -l; echo; echo CAPS:; grep -E '\''Cap|Seccomp|NoNewPrivs'\'' /proc/self/status; echo; echo DOCKERSOCK:; ls -la /var/run/docker.sock /run/docker.sock 2>&1; echo; echo DEV:; ls /dev; echo; echo MOUNTS:; mount | head -40 ; exit 1'
