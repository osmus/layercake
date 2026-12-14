FROM alpine:3.23

RUN apk add curl libosmium g++ make cmake zlib-dev expat-dev bzip2-dev lz4-dev

ENV DUCKDB_VERSION 2.0.1
RUN ARCH=$(uname -m) && \
    case "$ARCH" in \
        x86_64)  DIST="amd64" ;; \
        aarch64) DIST="arm64" ;; \
        *) echo "Unsupported arch: $ARCH" && exit 1 ;; \
    esac && \
    wget -q "https://github.com/duckdb/duckdb/releases/download/v${DUCKDB_VERSION}/duckdb-cli-linux-${DIST}-musl.tar.gz" \
         -O /tmp/duckdb.tar.gz && \
    tar -xzf /tmp/duckdb.tar.gz -C /usr/local/bin/ duckdb && \
    rm /tmp/duckdb.tar.gz
RUN duckdb -c 'INSTALL spatial; INSTALL osmium FROM community;'

COPY process.sh entrypoint.sh postprocess.sh /run/layercake/
COPY sql /run/layercake/sql
WORKDIR /run/layercake

RUN chmod +x process.sh entrypoint.sh

ENTRYPOINT ["/run/layercake/entrypoint.sh"]
