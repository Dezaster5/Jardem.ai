# Публичное демо Jardem.ai

После установки Android-приложение обращается к `https://<адрес>/api/v1`. Сайт и веб-приложение используют тот же адрес. Публичный режим запускает симуляцию и выдаёт каждому гостю отдельную сессию. Служебный вход доступен в локальной конфигурации проекта.

## Развёртывание на общем сервере

1. Проверьте свободные ресурсы и занятые порты. Разместите копию проекта в новом каталоге `/var/www/Jardem.ai`. Понадобится Docker Compose 2.24.4 или новее.
2. В GitHub Actions откройте успешную сборку нужного коммита. Распакуйте архив `jardem-web.tar.gz` из артефакта `jardem-web` в корень этой копии. Он содержит сайт и веб-приложение гражданина.
3. Создайте в корне копии файл `.env` с правами `0600`. Укажите `JARDEM_DB_PASSWORD` и `JARDEM_JWT_SECRET`, сгенерировав для каждого своё значение через `openssl rand -hex 32`. Установите `JARDEM_PUBLIC_ORIGIN` равным HTTPS-адресу сайта без завершающего слеша. При занятом порте 18080 задайте другой свободный локальный порт через `JARDEM_PORT`.
4. Соберите и запустите отдельный проект Docker. PostgreSQL и Redis остаются в его сети, а nginx слушает только на loopback.

```bash
docker compose -p jardem-public -f docker-compose.yml -f compose.public.yml config --quiet
docker compose -p jardem-public -f docker-compose.yml -f compose.public.yml up -d --build --wait
curl --fail http://127.0.0.1:18080/api/v1/health
```

5. В действующем обратном прокси добавьте отдельный HTTPS-хост со своим сертификатом и маршрутом на `127.0.0.1:18080`. Прокси должен поддерживать WebSocket и перезаписывать `X-Real-IP` реальным адресом клиента. Проверьте конфигурацию перед её применением. Проверьте сайт, `/app/citizen/` и `/api/v1/health` с внешнего подключения.

Остановить только Jardem.ai можно командой `docker compose -p jardem-public -f docker-compose.yml -f compose.public.yml stop`. Хранилище базы сохраняется. Для резервной копии используйте `pg_dump` внутри контейнера `db` этого проекта.

## Android и GitHub Releases

Для подписанной сборки задайте секреты GitHub Actions `JARDEM_ANDROID_KEYSTORE_BASE64` и `JARDEM_ANDROID_STORE_PASSWORD`. Хранилище PKCS#12 использует псевдоним `jardem-citizen` и одинаковый пароль для хранилища и ключа. Сохраните защищённую резервную копию ключа для последующих обновлений.

Запустите **Build Jardem.ai** с параметром `api_url=https://jardem.duckdns.org/api/v1`. Скачайте подписанный `Jardem-Citizen.apk` и файл контрольной суммы из артефакта `jardem-android`. Проверьте установку, гостевой вход и создание тестового вызова по HTTPS. Затем добавьте оба файла в GitHub Release. Для показа кнопки на сайте задайте `JARDEM_ANDROID_DOWNLOAD_URL` равным адресу опубликованного релиза или APK.
