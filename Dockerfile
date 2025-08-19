FROM golang:1.25.0-alpine3.22

ARG DART_SASS_VERSION
ARG HUGO_VERSION
ENV HUGO_BUILD_SRC=/hugo/src
ENV HUGO_BUILD_DEST=/hugo/dest
ENV TZ=America/Chicago
ENV HOME=/hugo

RUN apk --no-cache add --repository=http://dl-cdn.alpinelinux.org/alpine/edge/testing dart-sass=${DART_SASS_VERSION} && \
    apk --no-cache add --repository https://dl-cdn.alpinelinux.org/alpine/edge/community hugo=${HUGO_VERSION} && \
    apk --no-cache add git && \
    apk --no-cache add tzdata

RUN mkdir /hugo && chown -R 1000 /hugo

COPY ./entrypoint.sh /entrypoint.sh

WORKDIR /hugo

VOLUME ["/hugo/src", "/hugo/dest"]

EXPOSE 1313

USER 1000

ENTRYPOINT ["sh", "/entrypoint.sh"]
