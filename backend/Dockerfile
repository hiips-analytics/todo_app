FROM php:8.2-apache

# Installer les extensions PHP nécessaires
RUN docker-php-ext-install pdo pdo_mysql

# Activer le module mod_rewrite pour Apache
RUN a2enmod rewrite

# Copier la configuration PHP personnalisée
COPY php.ini /usr/local/etc/php/conf.d/custom.ini

# Copier les fichiers de l'application
COPY src/ /var/www/html/

# Donner les bonnes permissions
RUN chown -R www-data:www-data /var/www/html
RUN chmod -R 755 /var/www/html

WORKDIR /var/www/html

EXPOSE 80

CMD ["apache2-foreground"]
