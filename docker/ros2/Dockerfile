FROM ros:humble-ros-base

# Установка переменных окружения
ENV DEBIAN_FRONTEND=noninteractive
ENV QT_X11_NO_MITSHM=1

# Обновление и установка ROS2 desktop
RUN apt-get update && apt-get install -y \
    ros-humble-desktop \
    x11-apps \
    xauth \
    git \
    python3-pip \
    wget \
    curl \
    net-tools \
    iputils-ping \
    mesa-utils \
    libgl1-mesa-dri \
    libgl1-mesa-glx \
    && rm -rf /var/lib/apt/lists/*

# Установка ROS2 пакетов для работы с Gazebo
RUN apt-get update && apt-get install -y \
    ros-humble-gazebo-ros-pkgs \
    ros-humble-ros-ign-bridge \
    ros-humble-ros-ign-interfaces \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /ros2_ws

# Копирование entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Настройка окружения
RUN echo "source /opt/ros/humble/setup.bash" >> /root/.bashrc

ENTRYPOINT ["/entrypoint.sh"]
CMD ["bash"]
