# Simulation Environment (Gazebo + ROS2 via Docker Compose)

## How to run
```bash
docker compose up -d
```

## How to run commands on **Gazebo** container
```bash
docker compose exec -it gazebo <command>
```

## How to run commands on **ROS2** container
```bash
docker compose exec -it ros2 bash
source /opt/ros/humble/setup.bash
<command>
```
