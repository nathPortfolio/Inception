FROM alpine:3.19

# Update package index & install MariaDB & MariaDB client
RUN apk update && \
	apk add mariadb mariadb-client && \
    mkdir -p /run/mysqld && \
    chown -R mysql:mysql /run/mysqld && \
    mysql_install_db --user=mysql --datadir=/var/lib/mysql && \
    chown -R mysql:mysql /var/lib/mysql && \
    sed -i 's/skip-networking/#skip-networking/g' /etc/my.cnf.d/mariadb-server.cnf && \
    sed -i 's/#bind-address/bind-address/g' /etc/my.cnf.d/mariadb-server.cnf

# Copy initialization script to /tmp directory in container
COPY ./tools/init_db.sh /tmp/init_db.sh

# Make initialization script executable
RUN chmod +x /tmp/init_db.sh

# Set working directory to /tmp
WORKDIR /tmp

# Run initialization script when container starts
#CMD ./init_db.sh
ENTRYPOINT ./init_db.sh
