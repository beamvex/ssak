#!/bin/bash

export DOCKERFILE_BASE=Dockerfile.base
export DOCKERFILE_SLIM=Dockerfile.slim
export IMAGE_NAME=ssak
export IMAGE_VARIATION=slim
export IMAGE_BASE_TAG=base
export ARCH=amd64
export DEB_URL=https://dl.google.com/linux/direct/google-chrome-stable_current_${ARCH}.deb
export TMP=tmp
export CHROME_DEB=${TMP}/chrome.deb