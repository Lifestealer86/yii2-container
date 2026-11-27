# Yii2 Docker Environment (Apache + PHP + MySQL + phpMyAdmin)

Готовое окружение для разработки на **Yii2** с автоматической установкой фреймворка при первом запуске и пробросом настроек через `.env`.

## Структура проекта

```text
.env - порты и доступы к БД
docker-compose.yml - конфигурация сервисов
Dockerfile - сборка Apache + PHP + Composer
entrypoint.sh - скрипт автоустановки Yii2 при пустой папке app
app/ - директория с исходным кодом проекта (появляется после первой сборки)
```

## Быстрый старт

1. **Настройте окружение** (при необходимости отредактируйте `.env`):
   ```env
   APP_PORT=8090
   PMA_PORT=8091
   DB_PORT=3306

   MYSQL_ROOT_PASSWORD=root
   MYSQL_DATABASE=yii2_db
   MYSQL_USER=user
   MYSQL_PASSWORD=pass

   YII_TEMPLATE=yiisoft/yii2-app-basic
   ```

2. **Соберите и запустите контейнеры (в Linux меняем слово docker на podman):**
   ```bash
   docker-compose up -d --build
   ```

3. **Дождитесь установки Yii2** (при первом запуске Composer скачает зависимости в `./app`, это займет 1–2 минуты). Проверить статус можно командой:
   ```bash
   docker logs -f yii2_web
   ```

## Доступы (по умолчанию)

* **Приложение (Yii2):** http://localhost:8080
* **phpMyAdmin:** http://localhost:8081

## Полезные команды (в Linux меняем слово docker на podman)

* **Запуск с автоотслеживанием изменений (`Dockerfile` и `composer.json`):**
  ```bash
  docker-compose up -d --watch
  ```
* **Выполнение миграций и консольных команд Yii2:**
  ```bash
  docker exec -it yii2_web php yii migrate
  ```
* **Остановка контейнеров:**
  ```bash
  docker-compose down
  ```
