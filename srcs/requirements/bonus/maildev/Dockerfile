#FROM node:16-alpine

#RUN npm install -g maildev

#EXPOSE 1025 1080

#CMD ["maildev", "--web", "1080", "--smtp", "1025"]

FROM alpine:latest

WORKDIR /app

RUN apk update &&     apk add --no-cache nodejs npm

RUN npm install -g maildev

EXPOSE 1080 1025

CMD ["maildev", "--web", "1080", "--smtp", "1025"]
