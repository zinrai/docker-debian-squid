FROM debian:trixie-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        squid \
        ca-certificates \
    && rm -rf /var/lib/apt/lists/*

CMD ["squid", "-NYC"]
