# Linux System Info Service

Systemd-сервис для автоматического логирования ресурсов системы (CPU, RAM, uptime).

## Возможности
- Логирование CPU, RAM и времени работы системы каждые 30 секунд.
- Логи сохраняются в `/home/alim/lessons/scripts/linux-system-service/sysinfo.log`.
- Автоматический запуск при старте системы через systemd.

## Установка и запуск

1. Скопируйте systemd-файл:

```bash
sudo cp sysinfo.service /etc/systemd/system/

