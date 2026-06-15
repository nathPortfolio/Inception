FROM alpine:3.19

# Instalar vsftpd
RUN apk update && apk add --no-cache vsftpd

ARG FTP_USER
ARG FTP_PASS

# Crear usuario y configurar permisos
# Use the build-time arg `FTP_PASS` (not a hard-coded password)
RUN adduser -D -h /var/www/html $FTP_USER && \
    echo "$FTP_USER:$FTP_PASS" | chpasswd

# Copiar el archivo de configuración de vsftpd
COPY /conf/vsftpd.conf /etc/vsftpd/vsftpd.conf

# Copiar el archivo user_list
COPY /conf/user_list /etc/vsftpd/user_list

# Exponer el puerto FTP
EXPOSE 21

# Comando para iniciar vsftpd
ENTRYPOINT ["/usr/sbin/vsftpd", "/etc/vsftpd/vsftpd.conf"]


# FROM alpine:3.19

# # Instalar vsftpd
# RUN apk update && apk add --no-cache vsftpd

# ARG FTP_USER
# ARG FTP_PASS

# # Crear usuario y configurar permisos
# Example (commented): do not hard-code passwords in the Dockerfile
# RUN adduser -D -h /var/www/html numa && \
#     echo "numa:REPLACE_WITH_SECURE_PASSWORD" | chpasswd

# # Copiar el archivo de configuración de vsftpd
# COPY /conf/vsftpd.conf /etc/vsftpd/vsftpd.conf

# # Copiar el archivo user_list
# COPY /conf/user_list /etc/vsftpd/user_list

# # Exponer el puerto FTP
# EXPOSE 21

# # Comando para iniciar vsftpd
# ENTRYPOINT ["/usr/sbin/vsftpd", "/etc/vsftpd/vsftpd.conf"]
