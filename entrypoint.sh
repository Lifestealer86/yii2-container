#!/bin/bash
set -e

echo "precedence ::ffff:0:0/96  100" >> /etc/gai.conf

if [ ! -f /var/www/html/composer.json ]; then
    echo "Директория пуста. Устанавливаем ${YII_TEMPLATE} версии ${YII_VERSION}..."
    COMPOSER_ALLOW_SUPERUSER=1 composer create-project --prefer-dist "${YII_TEMPLATE}" /var/www/html "${YII_VERSION}" --no-interaction
    chmod -R 777 /var/www/html/runtime /var/www/html/web/assets
fi

exec "$@"