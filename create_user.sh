#!/bin/bash

# Проверка прав администратора
if [ "$EUID" -ne 0 ]; then
  echo "Ошибка: Скрипт должен быть запущен с правами root."
  exit 1
fi

# Запрос имени пользователя
read -p "Введите имя нового пользователя: " username

# Создание пользователя
sudo useradd -m -s /bin/bash "$username"
echo "$username:123456" | sudo chpasswd

# Проверка создания пользователя
if id "$username" &>/dev/null; then
  echo "Пользователь $username успешно создан."
else
  echo "Ошибка: Пользователь $username не был создан."
  exit 1
fi
