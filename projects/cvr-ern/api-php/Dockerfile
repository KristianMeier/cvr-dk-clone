FROM php:8.0-cli

COPY . /var/www/html/

WORKDIR /var/www/html

EXPOSE 4002

CMD [ "php", "-S", "0.0.0.0:4002", "server.php" ]
