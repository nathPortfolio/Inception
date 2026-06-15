#!/bin/bash

# Known vars
known_variables=("MYSQL_ROOT_PASSWORD" "MYSQL_DATABASE" "MYSQL_USER" "MYSQL_PASSWORD" "MYSQL_HOST" "WP_URL" "WP_TITLE" "WP_ADMIN_USER" "WP_ADMIN_PASSWORD" "WP_ADMIN_EMAIL" "WP_USER" "WP_USER_PASSWORD" "WP_EMAIL" "NGINX_HOST" "NGINX_PORT" "WP_REDIS_HOST" "WP_REDIS_PORT" "ADMINER_VERSION" "FTP_USER" "FTP_USER_PASSWORD")

# Values
known_values=("" "wordpress_db" "wp_user" "" "mariadb" "https://example.com" "\"My WordPress\"" "admin" "" "admin@example.com" "wp_user" "" "user@example.com" "example.com" "443" "redis" "6379" "4.8.1" "ftp_user" "")

# Request path & file name
echo "Enter path and file name to create :"
read filepath

# Create empty file if it doesn't exist
touch "$filepath"
echo "Archivo creado en $filepath"

# Iterate on known variables & their values
for i in "${!known_variables[@]}"; do
    var_name="${known_variables[$i]}"
    var_value="${known_values[$i]}"
    
    # Ask for unknown value
    if [ -z "$var_value" ]; then
        echo "Enter the value for the variable $var_name:"
        read var_value
    fi

    # Write var & its value to file
    echo "$var_name=$var_value" >> "$filepath"
    echo "Variable $var_name registered with value $var_value"
done

# Ask if there additional vars
while true; do
    echo "Do you want to add any additional variable? (yes/no):"
    read respuesta

    if [ "$respuesta" = "no" ]; then
        break
    elif [ "$respuesta" = "si" ]; then
        echo "Enter the new variable name:"
        read var_name
        echo "Introduce el valor para la variable $var_name:"
        read var_value
        echo "$var_name=$var_value" >> "$filepath"
        echo "Variable $var_name registered with value $var_value"
    else
        echo "Please answer with 'yes' or 'no'."
    fi
done

echo "The file has been updated with the variables provided."
