#!/bin/bash
set -e

if [ ! -f /var/www/html/composer.json ]; then
    echo "Директория пуста. Устанавливаем ${YII_TEMPLATE}..."
    composer create-project --prefer-dist ${YII_TEMPLATE} /var/www/html --no-interaction
    chown -R www-data:www-data /var/www/html
fi

exec "$@"
