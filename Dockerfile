FROM ghcr.io/engineer-man/piston

ENV PISTON_DATA_DIR=/tmp/piston
ENV PISTON_SANDBOX_DIR=/tmp/isolate

RUN mkdir -p /tmp/piston /tmp/isolate

EXPOSE 2000
