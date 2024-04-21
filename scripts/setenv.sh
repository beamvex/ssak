#!/bin/bash

export DOCKERFILE=Dockerfile.base
export IMAGE_NAME=ssak
export IMAGE_VARIATION=aplha-slim
export ARCH=amd64
export DEB_URL=https://dl.google.com/linux/direct/google-chrome-stable_current_${ARCH}.deb
export TMP=tmp
export CHROME_DEB=${TMP}/chrome.deb