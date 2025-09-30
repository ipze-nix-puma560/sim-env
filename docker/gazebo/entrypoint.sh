#!/bin/bash

# Настройка X11
xhost +local:root > /dev/null 2>&1

echo "Gazebo container started"
echo "GAZEBO_MASTER_URI: $GAZEBO_MASTER_URI"

# Запускаем bash по умолчанию
exec "$@"
