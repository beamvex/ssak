#!/bin/bash

. ./scripts/setenv.sh

mkdir ${TMP}

if [ ! -f ${CHROME_DEB} ]; then
    curl ${DEB_URL} -o ${CHROME_DEB} 

fi


docker build -t ${IMAGE_NAME}:${IMAGE_BASE_TAG} . -f ${DOCKERFILE_BASE} 

docker build -t ${IMAGE_NAME}:${IMAGE_VARIATION} . -f ${DOCKERFILE_SLIM} 