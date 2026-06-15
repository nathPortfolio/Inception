FROM alpine:3.18

# Set working directory
WORKDIR /var/www/html

# Install required PHP dependencies & extensions
RUN apk update && apk add --no-cache \
    php81 \
    php81-fpm \
    php81-cli \
    php81-mysqli \
    php81-json \
    php81-curl \
    php81-xml \
    php81-ctype \
    php81-zlib \
    php81-opcache \
    php81-gd \
    php81-mbstring \
    php81-dom \
    php81-session \
    php81-phar \
    php81-openssl \
    php81-fileinfo \
    php81-tokenizer \
    php81-simplexml \
    php81-xmlreader \
    php81-xmlwriter \
    php81-iconv \
    php81-exif \
    php81-intl \
    php81-zip \
    curl \
	mariadb-client \
    supervisor

# Create www-data user and group
RUN adduser -S -D -H www-data -G www-data || true

# Install WP-CLI
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && \
    mv wp-cli.phar /usr/local/bin/wp

# Download WordPress
RUN curl -O https://wordpress.org/latest.tar.gz && \
    tar -xzvf latest.tar.gz --strip-components=1 && \
    rm latest.tar.gz

# WordPress files' permission settings
RUN chown -R www-data:www-data /var/www/html && \
    chmod -R 755 /var/www/html

# Create PHP-FPM logs' directory
RUN mkdir -p /var/log/php-fpm && \
    chown www-data:www-data /var/log/php-fpm

# Copy custom PHP-FPM configuration file
COPY conf/www.conf /etc/php81/php-fpm.d/www.conf

# Copy WP conf script
COPY tools/wp_script.sh /usr/local/bin/wp_script.sh

# Ensures script is executable
RUN chmod +x /usr/local/bin/wp_script.sh

# Exposes only port 9000 for PHP_FPM
EXPOSE 9000

# Runs wp_script.sh script
#CMD ["/usr/local/bin/wp_script.sh"]
ENTRYPOINT ["/usr/local/bin/wp_script.sh"]
