#!/bin/sh

. ./scripts/setenv.sh

mkdir ${TMP}

if [ ! -f ${CHROME_DEB} ]; then
    wget ${DEB_URL} -O ${CHROME_DEB} 

fi

if [ ! -f ${AWSCLI_ZIP} ]; then

    wget "${AWSCLI_URL}" -O "${AWSCLI_ZIP}"

fi

docker build -t ${IMAGE_NAME}:${IMAGE_VARIATION} .  