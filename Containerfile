# SPDX-FileCopyrightText: © 2026 Nfrastack <code@nfrastack.com>
#
# SPDX-License-Identifier: MIT

ARG \
    BASE_IMAGE

FROM ${BASE_IMAGE}

LABEL \
        org.opencontainers.image.title="Postgresql" \
        org.opencontainers.image.description="Relational database" \
        org.opencontainers.image.url="https://hub.docker.com/r/nfrastack/postgres" \
        org.opencontainers.image.documentation="https://github.com/nfrastack/container-postgres/blob/main/README.md" \
        org.opencontainers.image.source="https://github.com/nfrastack/container-postgres.git" \
        org.opencontainers.image.authors="Nfrastack <code@nfrastack.com>" \
        org.opencontainers.image.vendor="Nfrastack <https://www.nfrastack.com>" \
        org.opencontainers.image.licenses="MIT"

ARG \
    POSTGRES_VERSION="REL_19_0" \
    POSTGRES_REPO_URL="https://github.com/postgres/postgres" \
    POSTGRES_ZABBIX_PLUGIN_VERSION \
    GOLANG_VERSION="1.27.5" \
    GIT_SHA

COPY CHANGELOG.md LICENSE README.md build-rules /usr/src/container/
COPY nfx/plugins /usr/src/plugins

ENV \
    IMAGE_NAME="nfrastack/postgres" \
    IMAGE_REPO_URL="https://github.com/nfrastack/container-postgres/"

RUN echo "" && \
    set -a && \
    eval "$(nfx info)" && \
    BUILD_ENV=" \
                 container/CONTAINER_ENABLE_SCHEDULING=TRUE \
                 container/CONTAINER_ENABLE_LOGROTATE=TRUE \
              " && \
    nfx build log image && \
    POSTGRES_BUILD_DEPS_ALPINE=" \
                                    bison \
                                    clang22 \
                                    coreutils \
                                    curl-dev \
                                    dpkg-dev \
                                    dpkg \
                                    flex \
                                    g++ \
                                    gcc \
                                    grep \
                                    icu-dev \
                                    krb5-dev \
                                    libc-dev \
                                    libedit-dev \
                                    liburing-dev \
                                    libxml2-dev \
                                    libxslt-dev \
                                    linux-headers \
                                    llvm22-dev \
                                    lz4-dev \
                                    make \
                                    openldap-dev \
                                    openssl-dev \
                                    perl-dev \
                                    perl-ipc-run \
                                    perl-utils \
                                    python3-dev \
                                    tcl-dev \
                                    util-linux-dev \
                                    zlib-dev \
                                    zstd-dev \
                                " \
                                && \
    \
    POSTGRES_ZABBIX_BUILD_DEPS_ALPINE=" \
                                        make \
                                    " \
                                    && \
    \
    POSTGRES_RUN_DEPS_ALPINE=" \
                                icu-data-full \
                                icu-libs \
                                krb5-libs \
                                libcurl \
                                libedit \
                                libldap \
                                libpq \
                                liburing \
                                llvm22 \
                                lz4-libs \
                                musl-locales \
                                openssl \
                                zstd-libs \
                            " \
                            && \
    nfx user add --uid 70 --gid 70 --group postgres --home /var/lib/postgresql --shell /sbin/nologin postgres && \
    nfx package update && \
    nfx package upgrade && \
    nfx package install \
                        POSTGRES_BUILD_DEPS \
                        POSTGRES_RUN_DEPS \
                    && \
    \
    nfx package build go ${GOLANG_VERSION} buildtime && \
    mkdir -p /container/nfx/plugins/postgres && \
    cd /usr/src/plugins/postgres/replication-hba && \
    CGO_ENABLED=0 go build -trimpath -ldflags "-s -w" -o /container/nfx/plugins/postgres/replication-hba . && \
    cd / && \
    rm -rf /usr/local/go /usr/local/bin/go /root/go /root/.cache/go-build && \
    \
    if [ -f "/usr/local/bin/zabbix_agent2" ]; then \
        POSTGRES_ZABBIX_PLUGIN_VERSION=${POSTGRES_ZABBIX_PLUGIN_VERSION:-"$(zabbix_agent2 --version | head -n1 | awk {'print $3'})"} ; \
    fi ; \
    if [ -n "${POSTGRES_ZABBIX_PLUGIN_VERSION}" ] && [ -f "/usr/local/bin/zabbix_agent2" ]; then \
        nfx package install \
                        POSTGRES_ZABBIX_BUILD_DEPS \
                        && \
        nfx package build go ${GOLANG_VERSION} buildtime && \
        echo "Downloading and Building Postgres Zabbix Plugin version ${POSTGRES_ZABBIX_PLUGIN_VERSION}" && \
        mkdir -p /usr/src/postgres-zabbix-plugin && \
        nfx fetch --extract /usr/src/postgres-zabbix-plugin --strip-components 2 "https://cdn.zabbix.com/zabbix-agent2-plugins/sources/postgresql/zabbix-agent2-plugin-postgresql-${POSTGRES_ZABBIX_PLUGIN_VERSION}.tar.gz" && \
        cd /usr/src/postgres-zabbix-plugin && \
        make && \
        strip zabbix-agent2-plugin-postgresql && \
        mkdir -p /var/lib/zabbix/plugins && \
        cp zabbix-agent2-plugin-postgresql /var/lib/zabbix/plugins && \
        nfx build log add "Postgres Zabbix Plugin" "${POSTGRES_ZABBIX_PLUGIN_VERSION}" "zabbix.com" ; \
    fi && \
    nfx build repo clone "${POSTGRES_REPO_URL}" "${POSTGRES_VERSION}" /usr/src/postgres && \
    cd /usr/src/postgres && \
    awk '$1 == "#define" && $2 == "DEFAULT_PGSOCKET_DIR" && $3 == "\"/tmp\"" { $3 = "\"/var/run/postgresql\""; print; next } { print }' src/include/pg_config_manual.h > src/include/pg_config_manual.h.new && \
    grep '/var/run/postgresql' src/include/pg_config_manual.h.new && \
    mv src/include/pg_config_manual.h.new src/include/pg_config_manual.h && \
    LLVM_CONFIG="/usr/lib/llvm22/bin/llvm-config" && \
    CLANG=clang-22 && \
    case "$(dpkg-architecture --query DEB_BUILD_ARCH 2>/dev/null || uname -m)" in amd64|x86_64) CFLAGS="-O3 -march=x86-64-v2 -mtune=generic" ;; *) CFLAGS="-O3" ;; esac && \
    LDFLAGS="-Wl,-O1 -Wl,--as-needed" && \
    ./configure \
        --build="$(dpkg-architecture --query DEB_BUILD_GNU_TYPE)" \
        --prefix=/usr/local \
        --with-includes=/usr/local/include \
        --with-libraries=/usr/local/lib \
        --with-system-tzdata=/usr/share/zoneinfo \
        --with-pgport=5432 \
        --disable-rpath \
        --enable-integer-datetimes \
        --enable-thread-safety \
        --enable-tap-tests \
        --with-gnu-ld \
        --with-gssapi \
        --with-icu \
        --with-ldap \
        --with-libcurl \
        --with-liburing \
        --with-libxml \
        --with-libxslt \
        --with-llvm \
        --with-lz4 \
        --with-openssl \
        --with-perl \
        --with-python \
        --with-tcl \
        --with-uuid=e2fs \
        --with-zstd \
        && \
    make -j$(grep -c ^processor /proc/cpuinfo) world-bin && \
    make install-world-bin && \
    make -j$(grep -c ^processor /proc/cpuinfo) -C contrib && \
    make -C contrib/ install && \
    cd / && \
    nfx package install \
                    POSTGRES_RUN_DEPS \
                    && \
    PGVER=$(echo ${POSTGRES_VERSION#REL_} | tr '_' '.') && \
    nfx build log add "Postgresql" "${PGVER}" "${POSTGRES_REPO_URL}" && \
    rm -rf \
	        /usr/local/share/doc \
	        /usr/local/share/man \
            && \
    nfx package remove \
                    POSTGRES_BUILD_DEPS \
                    POSTGRES_ZABBIX_BUILD_DEPS \
                    && \
    nfx package cleanup && \
    nfx build sbom snapshot

EXPOSE 5432

COPY rootfs /

