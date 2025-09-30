FROM gazebo:libgazebo11-focal

# Установка переменных окружения
ENV DEBIAN_FRONTEND=noninteractive
ENV QT_X11_NO_MITSHM=1

# Установка полного Gazebo
RUN apt-get update && apt-get install -y \
    gazebo11 \
    gazebo11-plugin-base \
    libgazebo11-dev \
    x11-apps \
    xauth \
    mesa-utils \
    libgl1-mesa-dri \
    libgl1-mesa-glx \
    dbus-x11 \
    wget \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

# Скачивание моделей Gazebo
RUN mkdir -p /root/.gazebo/models && \
    wget -q -O /tmp/models.tar.gz http://models.gazebosim.org/model/1.0/model.tar.gz && \
    tar -xzf /tmp/models.tar.gz -C /root/.gazebo/models/ || true

# Настройка переменных окружения Gazebo
ENV GAZEBO_MODEL_PATH=/usr/share/gazebo-11/models:/root/.gazebo/models
ENV GAZEBO_RESOURCE_PATH=/usr/share/gazebo-11
ENV GAZEBO_MODEL_DATABASE_URI=http://models.gazebosim.org

WORKDIR /workspace

# Скрипт для запуска
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["bash"]
