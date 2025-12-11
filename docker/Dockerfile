# Version arguments
ARG TARGET_DEVICE="desktop"
ARG UBUNTU_VERSION="22.04"
ARG ZED_SDK_VERSION="4.2.3"
ARG CUDA_VERSION="12.6.3"

# Use Stereolabs ZED SDK 4.2.3 base image with CUDA 11.8 and Ubuntu 22.04 if up to date
# Use whatever is declared in the versions for the zed-ros2-wrapper otherwise
FROM zed_ros2_${TARGET_DEVICE}_u${UBUNTU_VERSION}_sdk_${ZED_SDK_VERSION}_cuda_${CUDA_VERSION}:latest

# Allow overriding at build time
ARG ROS_DISTRO="humble"
ENV ROS_DISTRO=${ROS_DISTRO}

# Install X11 display server utilities, RViz2 and ROS 2 OctoMap packages.
RUN apt-get update && apt-get install -y \
    # x11-xserver-utils \ 
    # ros-${ROS_DISTRO}-rviz2 \
    # ros-${ROS_DISTRO}-depthimage-to-laserscan \
    ros-${ROS_DISTRO}-octomap \
    ros-${ROS_DISTRO}-octomap-ros \
    ros-${ROS_DISTRO}-octomap-mapping \
    ros-${ROS_DISTRO}-octomap-server \
    # ros-$[ROS_DISTRO]-rtabmap-ros \
    && rm -rf /var/lib/apt/lists/*
