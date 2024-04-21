#!/bin/bash

. ./scripts/setenv.sh

ENTRYPOINT="/bin/bash"

docker run -it --rm --entrypoint "${ENTRYPOINT}" --name test \
    ${IMAGE_NAME}:${IMAGE_BASE_TAG} \
    $1