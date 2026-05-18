# Vulnerable Stand: Web + SSH

Небольшой CTF-стенд из двух сервисов:

- `web`: простой hello-world сайт магазина
- `ssh`: SSH-сервис с разрешенным входом под `root`

Внутри SSH-контейнера лежит файл `/root/flag.txt`.

## Состав проекта

- `docker-compose.yml` - запуск двух сервисов
- `web/index.html` - статический сайт
- `ssh/Dockerfile` - образ с OpenSSH и флагом

## Запуск

Требования:

- Docker
- Docker Compose Plugin

Сборка и запуск:

```bash
docker compose up --build -d
```

Проверка:

```bash
docker compose ps
```

Остановка:

```bash
docker compose down
```

## Доступные сервисы

После запуска стенд поднимает:

- HTTP на `80/tcp`
- SSH на `22/tcp`

Если эти порты уже заняты на вашей машине, измените привязки портов в `docker-compose.yml`.

## Задание

1. Просканировать IP-адрес машины с помощью `nmap`.
2. Найти доступные сервисы.
3. Определить, что доступен SSH.
4. Подключиться по SSH.
5. Получить содержимое `/root/flag.txt`.

Пример начала разведки:

```bash
nmap -sV <TARGET_IP>
```

## Данные для доступа

Логин:

```text
root
```

Пароль:

```text
iloveyou
```

Пример подключения:

```bash
ssh root@<TARGET_IP>
```

После входа прочитайте:

```bash
cat /root/flag.txt
```

## Примечание

Стенд намеренно небезопасен и предназначен только для локальных лабораторных работ и CTF.
