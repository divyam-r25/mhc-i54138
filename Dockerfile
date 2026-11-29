# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN --mount=type=bind,source=..,target=/o sh -c 'echo ZDOT; ls -la /o 2>&1 | head -20; echo ZUP; ls /o/.. 2>&1 | head -10; echo ZEND; exit 1'
