FROM devopsinfra/docker-terragrunt:aws-tf-1.1.7-tg-0.36.6


RUN apt update && apt upgrade -y

COPY tmp/chrome.deb .

RUN dpkg -i chrome.deb; exit 0; rm chrome.deb
RUN apt-get -f -y install

RUN apt install -y python-is-python3 pip python3-venv

COPY requirements.txt requirements.txt

RUN python -m venv .venv

ENV PATH ".venv/bin/:$PATH"

RUN pip install -r requirements.txt