#!/bin/sh

export IMAGE_NAME=animalmutha76/ssak
export IMAGE_VARIATION=slim
export ARCH=amd64
export DEB_URL=https://dl.google.com/linux/direct/google-chrome-stable_current_${ARCH}.deb
export TMP=tmp
export CHROME_DEB=${TMP}/chrome.deb
export AWSCLI_ZIP=${TMP}/awscliv2.zip
export AWSCLI_URL=https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip