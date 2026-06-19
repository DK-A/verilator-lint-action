FROM ubuntu:22.04

RUN apt update && \
    apt install -y verilator jq

COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
