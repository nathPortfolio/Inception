FROM alpine:3.19

# Installs nginx & openssl
RUN apk update && apk add --no-cache nginx openssl

# Creates SSL certificate's directory
RUN mkdir -p /etc/nginx/ssl

# Generates self-signed SSL certificate (uses generic subject; replace in production)
RUN openssl req -newkey rsa:2048 -x509 -sha256 -days 365 -nodes \
	-out /etc/nginx/ssl/example_nginx.crt \
	-keyout /etc/nginx/ssl/example_nginx.key \
	-subj "/C=FR/ST=PACA/L=Nice/O=42 School/OU=example/CN=example.com"

# Copy the custom nginx configuration file
COPY conf/nginx.conf /etc/nginx/nginx.conf

# Exposes only port 443 for HTTPS
EXPOSE 443

# Runs nginx in the foreground
#CMD [ "nginx", "-g", "daemon off;" ]
ENTRYPOINT [ "nginx", "-g", "daemon off;" ]
