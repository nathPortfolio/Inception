FROM debian:buster

RUN apt -y update 

COPY ./tools/script.sh /

RUN apt install wget -y && apt install php php-mysql  -y

RUN chmod +x /script.sh

EXPOSE 8080

CMD ["/script.sh"]
