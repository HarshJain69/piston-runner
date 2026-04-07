FROM ghcr.io/engineer-man/piston

# switch to root to create dirs
USER root

# create writable dirs
RUN mkdir -p /tmp/piston /tmp/isolate \
    && chmod -R 777 /tmp/piston /tmp/isolate

# force piston to use writable dirs
ENV PISTON_DATA_DIR=/tmp/piston
ENV PISTON_SANDBOX_DIR=/tmp/isolate
ENV TMPDIR=/tmp

# switch back (important for security)
USER piston

EXPOSE 2000

# override default command (important)
CMD ["node", "/piston/api/src/index.js"]
