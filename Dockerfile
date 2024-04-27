FROM ubuntu:latest

RUN apt update && apt upgrade -y

RUN apt install -y python-is-python3 pip python3-venv git make unzip 

COPY tmp/chrome.deb .

RUN dpkg -i chrome.deb; exit 0; rm chrome.deb
RUN apt-get -f -y install

COPY tmp/awscliv2.zip .
RUN unzip awscliv2.zip 
RUN ./aws/install

COPY requirements.txt requirements.txt

RUN python -m venv .venv

ENV PATH ".venv/bin/:$PATH"

RUN pip install -r requirements.txt

COPY tmp/terraform.zip .
RUN unzip terraform.zip 
RUN mv terraform /usr/bin/

COPY tmp/terragrunt /usr/bin/
RUN chmod 770 /usr/bin/terragrunt