# syntax=docker/dockerfile:1
#
ARG IMAGEBASE=frommakefile
#
FROM ${IMAGEBASE}
#
ENV \
    CRYPTOGRAPHY_DONT_BUILD_RUST=1
#
RUN set -xe \
    && apk add -Uu --no-cache --purge \
    #   ca-certificates \
    #   curl \
        git \
        pngquant \
        py3-cairosvg \
        py3-pillow \
    && apk add --no-cache -uU --virtual .build-dependencies \
        build-base \
        cython \
        python3-dev \
    && pip3 install --no-cache-dir --upgrade --break-system-packages \
        setuptools \
        wheel \
    && pip3 install -v --no-cache-dir --break-system-packages \
        mkdocs-material \
        mkdocs-material-extensions \
        \
        mkdocs-awesome-pages-plugin \
        mkdocs-git-authors-plugin \
        mkdocs-git-revision-date-localized-plugin \
        mkdocs-macros-plugin \
        mkdocs-meta-descriptions-plugin \
        mkdocs-minify-plugin \
        mkdocs-redirects \
        tzdata \
    && apk del --purge .build-dependencies \
    && rm -rf /var/cache/apk/* /tmp/* /root/.cache /root/.cargo
#
VOLUME /home/alpine/project
#
EXPOSE 8000
#
HEALTHCHECK \
    --interval=2m \
    --retries=5 \
    --start-period=5m \
    --timeout=10s \
    CMD wget -q -T '2' -O /dev/null ${HEALTHCHECK_URL:-"http://localhost:8000/"} || exit 1

ENTRYPOINT ["/usershell"]
CMD ["mkdocs", "serve"]
