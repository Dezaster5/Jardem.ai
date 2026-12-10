# Jardem.ai — лабораторные работы 1–4

Тема: **Development of an AI-Powered Emergency Services Aggregation Platform with First Aid Assistance, Resource Coordination, and Route Optimization**.

Авторы: Тусупкали Мирас Олжасұлы, Оспан Рамазан Ерікұлы, Кужахметов Диас Дауренович.

## Запуск на Windows

Для первого запуска после клонирования откройте PowerShell в корне проекта. Понадобятся Docker Desktop, Node.js 24.15+, npm и Flutter.

```powershell
.\Start-Jardem.ps1 -Build
```

Чтобы повторно запустить готовую локальную сборку:

```powershell
.\Start-Jardem.ps1
```

Сборка создаёт `web/dist`, `mobile/citizen/build/web` и `mobile/responder/build/web`. Docker хранит данные PostgreSQL в отдельном томе.

Адреса:

- Сайт: http://localhost:8080/
- Гражданин: http://localhost:8080/app/citizen/
- Бригада: http://localhost:8080/app/responder/
- Документация API: http://localhost:8080/api/docs

Демонстрационный вход бригады: **smp7**, PIN **1234**. Для реальных персональных данных эта авторизация не предназначена.

Остановка: `.\Stop-Jardem.ps1`. Сборки проверены с Node.js 24.19.0 и Flutter 3.44.1.

## Что проверено

Проверены сборка React, 67 тестов Vitest, веб-сборки обоих Flutter-приложений и локальный запуск контейнеров. Через API проверены четыре службы, список экипажей, геометрия маршрута, создание и отмена тестового вызова.

## Изменения для локального запуска

1. В `docker-compose.yml` проверка PostgreSQL теперь использует TCP `-h 127.0.0.1`: это предотвращает ложную готовность во время первого запуска временного сервера PostgreSQL.
2. Установленный Flutter 3.44.1 обновил совместимые с SDK записи `meta` и `test_api` в двух `pubspec.lock`.

Текущая версия использует правила triage и алгоритмы оптимизации. LLM и помощник первой помощи не реализованы и в отчёте обозначены как развитие темы.
