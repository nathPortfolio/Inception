#!/bin/sh

# Create database
echo "CREATE DATABASE IF NOT EXISTS $MYSQL_DATABASE;" >> /tmp/init.sql

# Create user ncardozo with permissions from any host
echo "GRANT ALL PRIVILEGES ON $MYSQL_DATABASE.* TO '$MYSQL_USER'@'%' IDENTIFIED BY '$MYSQL_PASSWORD';" >> /tmp/init.sql

# Create root user with permissions from any host
echo "GRANT ALL PRIVILEGES ON *.* TO 'root'@'%' IDENTIFIED BY '$MYSQL_ROOT_PASSWORD' WITH GRANT OPTION;" >> /tmp/init.sql

# Apply changes & reset privileges
echo "FLUSH PRIVILEGES;" >> /tmp/init.sql

# Starting MariaDB server with initialization file
mysqld --user=mysql --init-file=/tmp/init.sql