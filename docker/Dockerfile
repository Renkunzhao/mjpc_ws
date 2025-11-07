# 基于ros-humble的Ubuntu 22.04镜像
FROM osrf/ros:humble-desktop-full

# 关闭交互
ENV DEBIAN_FRONTEND=noninteractive

    # 换源
RUN apt update && \
    # 管理软件源、GPG秘钥、APT开启https下载、CA证书
    apt install -y lsb-release software-properties-common gnupg2 apt-transport-https ca-certificates python3-pip && \
    # 常用网络包
    apt install -y iputils-ping iproute2 wget curl && \
    # 构建工具、代码管理、数学库、空间管理
    apt install -y build-essential cmake git vim gdb libboost-all-dev libeigen3-dev ncdu && \
    # 合并compile_commands.json文件
    apt install -y jq && \
    # 格式化代码
    apt install -y clang-format && \
    # rviz/ros 可视化依赖
    apt install -y gnome-terminal dbus-x11 && \
    # joystick
    apt install -y joystick usbutils udev

    # ROS plotjuggler
RUN apt install -y ros-humble-plotjuggler-ros

    # 配置 ssh 服务
RUN apt install -y openssh-server && \
    echo "root:'" | chpasswd && \
    # 允许 root 通过 SSH 访问
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
    
    # 安装工程依赖
    # unitree_mujoco
RUN apt install -y libglfw3-dev libxinerama-dev libxcursor-dev libxi-dev libyaml-cpp-dev && \
    # go2_description
    apt install -y ros-humble-joint-state-publisher-gui && \
    # unitree_ros2
    apt install -y ros-humble-rmw-cyclonedds-cpp ros-humble-rosidl-generator-dds-idl && \
    # go2_wbc
    apt install -y ros-humble-pinocchio joystick

RUN apt-get install -y cmake libgl1-mesa-dev libxinerama-dev libxcursor-dev libxrandr-dev libxi-dev ninja-build zlib1g-dev clang-12

# 复制入口脚本到容器
COPY workspace-config.sh /workspace-config.sh
# 使用 entrypoint.sh 作为容器的入口点
ENTRYPOINT ["/workspace-config.sh"]

