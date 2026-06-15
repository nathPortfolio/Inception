FROM debian:latest

RUN apt update && apt install -y git build-essential make

RUN git clone https://github.com/noalexan/webserv.git /webserv

WORKDIR /webserv

RUN make

ENTRYPOINT ["/webserv/webserv"]
