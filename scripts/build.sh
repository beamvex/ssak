#!/bin/bash

DOCKERFILE=Dockerfile.base
IMAGE_NAME=ssak
IMAGE_VARIATION=aplha-slim
ARCH=amd64
DEB_URL=https://dl.google.com/linux/direct/google-chrome-stable_current_${ARCH}.deb
TMP=tmp
CHROME_DEB=${TMP}/chrome.deb

mkdir ${TMP}

if [ ! -f ${CHROME_DEB} ]; then
    curl ${DEB_URL} -o ${CHROME_DEB} 

fi


docker build -t ${IMAGE_NAME}:${IMAGE_VARIATION} . -f ${DOCKERFILE}