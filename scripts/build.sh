#!/bin/bash

mkdir tmp

curl https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb -o tmp/chrome.deb

docker build -t ssak:aplha-slim . -f Dockerfile.base