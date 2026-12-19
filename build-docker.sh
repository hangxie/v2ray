#!/bin/bash

VERSION=${VERSION:-$("$(dirname "$0")"/latest-version.sh)} || exit 1

docker context create multi-platform
docker buildx create multi-platform --platform linux/amd64,linux/arm64,linux/arm --use

docker buildx build --push \
    --platform linux/amd64,linux/arm64,linux/arm \
    -t hangxie/v2ray:${VERSION} -t hangxie/v2ray:latest \
    --build-arg VERSION=${VERSION} \
    .
