FROM ghcr.io/engineer-man/piston

USER root

# create writable dirs
RUN mkdir -p /tmp/piston /tmp/isolate \
    && chmod -R 777 /tmp

# env for writable paths
ENV PISTON_DATA_DIR=/tmp/piston
ENV PISTON_SANDBOX_DIR=/tmp/isolate
ENV TMPDIR=/tmp

# switch back
USER piston

EXPOSE 2000
