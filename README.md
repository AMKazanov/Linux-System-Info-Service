# Linux System Info Logger

Простой проект для практики администрирования Linux: создание systemd-сервиса, который собирает информацию о системе и записывает её в лог-файл.

## 📌 Возможности
- Автоматический сбор информации о дате, аптайме, использовании памяти и загрузке CPU.  
- Запись данных в лог-файл (`sysinfo.log`).  
- Автозапуск при старте системы через `systemd`.  

## 🚀 Установка и запуск

```bash
# Клонировать репозиторий
git clone git@github.com:USERNAME/linux-system-service.git
cd linux-system-service

# Сделать скрипт исполняемым
chmod +x sysinfo.sh

# Скопировать сервис в систему
sudo cp sysinfo.service /etc/systemd/system/

# Перезагрузить systemd
sudo systemctl daemon-reload

# Включить автозапуск и запустить сервис
sudo systemctl enable sysinfo.service
sudo systemctl start sysinfo.service

# Проверить статус сервиса
systemctl status sysinfo.service

# По умолчанию логи сохраняются рядом со скриптом в файле sysinfo.log.
# Для проверки используйте:
tail -f /home/USERNAME/linux-system-service/sysinfo.log


# Остановка и удаление
# Остановить сервис
sudo systemctl stop sysinfo.service

# Убрать из автозагрузки
sudo systemctl disable sysinfo.service

# Удалить сервис
sudo rm /etc/systemd/system/sysinfo.service
sudo systemctl daemon-reload

# (по желанию) удалить сам проект
rm -rf ~/linux-system-service

