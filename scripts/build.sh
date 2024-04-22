#!/bin/sh

. ./scripts/setenv.sh

mkdir ${TMP}

if [ ! -f ${CHROME_DEB} ]; then
    wget ${DEB_URL} -O ${CHROME_DEB} 

fi

docker build -t ${IMAGE_NAME}:${IMAGE_VARIATION} .  