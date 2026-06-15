#!/bin/sh

# Wait few seconds to make sure MariaDB is active & available
sleep 10

# Check if wp-config.php file already exists
if [ ! -f /var/www/html/wp-config.php ]; then

	# Create the wp-config.php file using wp-cli
	echo "Creating wp-config.php..."
	wp config create \
		--dbname=${MYSQL_DATABASE} \
		--dbuser=${MYSQL_USER} \
		--dbpass=${MYSQL_PASSWORD} \
		--dbhost=${MYSQL_HOST} \
		--path=/var/www/html \
		--allow-root
	echo "wp-config.php created."

	# Install WordPress with provided details
	echo "Installing WordPress..."
	wp core install \
		--url=${WP_URL} \
		--title="${WP_TITLE}" \
		--admin_user=${WP_ADMIN_USER} \
		--admin_password=${WP_ADMIN_PASSWORD} \
		--admin_email=${WP_ADMIN_EMAIL} \
		--path=/var/www/html \
		--allow-root
	echo "WordPress installed."

	# Add PHP path before executing wp-cli command
	export PATH=$PATH:/usr/bin:/usr/sbin

	# Create new additional user
	wp user create \
		${WP_USER} \
		${WP_EMAIL} \
		--role=author \
		--user_pass=${WP_USER_PASSWORD} \
		--path=/var/www/html \
		--allow-root

	echo "WordPress installed and configured correctly."

else
	echo "The wp-config.php file already exists. Skipping WordPress installation."
fi

# Check if Redis settings are already present in wp-config.php
if ! grep -q "WP_REDIS_HOST" /var/www/html/wp-config.php; then
    echo "Adding Redis configurations to wp-config.php"
    
    # Insert the Redis configuration lines before the line “/* That's all, stop editing! */”
    sed -i "/\/\* That's all, stop editing! Happy publishing. \*\//i \\
    define('WP_REDIS_HOST', getenv('WP_REDIS_HOST') ?: 'redis'); \\
    define('WP_REDIS_PORT', getenv('WP_REDIS_PORT') ?: 6379);" /var/www/html/wp-config.php
else
    echo "Redis settings are already present in wp-config.php."
fi

# Execute PHP-FPM in the foreground to keep the container active
exec php-fpm81 -F