#!/bin/bash

# Update package lists
apt update -y

# Install Apache
apt install apache2 -y

# Install MySQL
apt install mysql-server -y

# Install PHP and required WordPress modules
apt install php php-mysql libapache2-mod-php php-cli php-curl php-gd php-mbstring php-xml php-xmlrpc php-soap php-intl php-zip wget tar -y

# Start and enable services
systemctl start apache2
systemctl enable apache2

systemctl start mysql
systemctl enable mysql

# Download WordPress
cd /tmp
wget https://wordpress.org/latest.tar.gz

# Extract WordPress
tar -xzf latest.tar.gz

# Remove default Apache page
rm -f /var/www/html/index.html

# Copy WordPress files to web root
cp -r /tmp/wordpress/* /var/www/html/

# Set correct ownership and permissions
chown -R www-data:www-data /var/www/html
find /var/www/html -type d -exec chmod 755 {} \;
find /var/www/html -type f -exec chmod 644 {} \;

# Restart Apache
systemctl restart apache2