# syntax=docker/dockerfile:1.7

# ---------------------------------------------------------------------------
# Valkey 9 (server + CLI + sentinel) compiled from official source on
# Debian 13 (trixie-slim) with OpenSSL TLS and jemalloc.
#
# Drop-in compatible with official valkey/valkey:9: /data volume, valkey user
# (999:999), port 6379, VALKEYCLI_AUTH / REDISCLI_AUTH support, and rootless
# read-only container operation.
# ---------------------------------------------------------------------------

ARG DEBIAN_BASE=debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0

ARG VALKEY_VERSION=9.2.2
ARG VALKEY_SHA256=3f9c5968701a17f16497f77396e2d1ea658c65533a455a0584d7d93fb6c072c8

ARG VALKEY_UID=999
ARG VALKEY_GID=999

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/valkey-docker"

# ---- Stage 1: compile Valkey 9 from verified official source ---------------
FROM ${DEBIAN_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG VALKEY_VERSION
ARG VALKEY_SHA256

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get -y --no-install-recommends upgrade \
    && apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        curl \
        dpkg-dev \
        libc6-dev \
        libssl-dev \
        pkg-config \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /usr/src/valkey

RUN set -eux; \
    curl -fsSL --retry 3 "https://github.com/valkey-io/valkey/archive/refs/tags/${VALKEY_VERSION}.tar.gz" -o /tmp/valkey.tar.gz; \
    printf '%s  /tmp/valkey.tar.gz\n' "${VALKEY_SHA256}" | sha256sum -c -; \
    tar -xzf /tmp/valkey.tar.gz -C /usr/src/valkey --strip-components=1; \
    rm -f /tmp/valkey.tar.gz; \
    grep -E '^ *createBoolConfig[(]"protected-mode",.*, *1 *,.*[)],$' src/config.c; \
    sed -ri 's!^( *createBoolConfig[(]"protected-mode",.*, *)1( *,.*[)],)$!\10\2!' src/config.c; \
    grep -E '^ *createBoolConfig[(]"protected-mode",.*, *0 *,.*[)],$' src/config.c; \
    gnuArch="$(dpkg-architecture --query DEB_BUILD_GNU_TYPE)"; \
    dpkgArch="$(dpkg --print-architecture)"; \
    extraJemalloc="--build=${gnuArch}"; \
    case "${dpkgArch##*-}" in \
        amd64|i386|x32) extraJemalloc="${extraJemalloc} --with-lg-page=12" ;; \
        *) extraJemalloc="${extraJemalloc} --with-lg-page=16" ;; \
    esac; \
    extraJemalloc="${extraJemalloc} --with-lg-hugepage=21"; \
    grep -F 'cd jemalloc && ./configure ' deps/Makefile; \
    sed -ri "s!cd jemalloc && ./configure !&${extraJemalloc} !" deps/Makefile; \
    grep -F "cd jemalloc && ./configure ${extraJemalloc} " deps/Makefile; \
    BUILD_TLS=yes make -C src -j"$(nproc)" all; \
    BUILD_TLS=yes make -C src install; \
    find /usr/local/bin -maxdepth 1 -type f -executable -exec strip '{}' +; \
    install -d /opt/notices; \
    if [ -f COPYING ]; then install -m 0644 COPYING /opt/notices/COPYING; fi; \
    if [ -d LICENSES ]; then cp -a LICENSES /opt/notices/; fi

# ---- Stage 2: fully upgraded Debian 13 runtime OS layer --------------------
FROM ${DEBIAN_BASE} AS os-base

ARG VALKEY_UID
ARG VALKEY_GID

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get -y --no-install-recommends upgrade \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        libssl3t64 \
        tini \
        tzdata \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* \
    && groupadd --system --gid "${VALKEY_GID}" valkey \
    && useradd --system --uid "${VALKEY_UID}" --gid valkey \
        --home-dir /data --no-create-home --shell /usr/sbin/nologin valkey \
    && install -d -o valkey -g valkey -m 0750 /data

# ---- Stage 3: clean multi-arch runtime image (zero base-upgrade waste) -----
FROM scratch

ARG VALKEY_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /
COPY --from=builder /usr/local/bin/ /usr/local/bin/
COPY --from=builder /opt/notices/ /usr/share/doc/valkey-notices/
COPY --chmod=0755 docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    DEBIAN_FRONTEND=noninteractive \
    VALKEY_VERSION=${VALKEY_VERSION}

RUN valkey-server --version && valkey-cli --version

LABEL org.opencontainers.image.title="Valkey 9 (Debian 13)" \
      org.opencontainers.image.description="Hardened, multi-arch Debian 13 (trixie-slim) build of Valkey 9 from official source with OpenSSL TLS, drop-in compatible with valkey/valkey:9." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/valkey" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${VALKEY_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="BSD-3-Clause AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.valkey.upstream_version="${VALKEY_VERSION}"

VOLUME /data
WORKDIR /data

USER valkey
EXPOSE 6379

HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
    CMD ["sh", "-c", "valkey-cli --no-auth-warning ping | grep -qx PONG"]

ENTRYPOINT ["/usr/bin/tini", "--", "docker-entrypoint.sh"]
CMD ["valkey-server"]
