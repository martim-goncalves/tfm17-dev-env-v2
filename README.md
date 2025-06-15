# Add-ons
This README describes what add-ons had to be installed to make RTAB-Map and ORB-SLAM3 viable with the V1 image.

1. Start the container;
2. Clone relevant custom package repositories;
3. Install `libeigen3-dev`;
4. Install [Pangolin](https://github.com/stevenlovegrove/Pangolin);
5. Install [ORB-SLAM3](https://github.com/zang09/ORB-SLAM3-STEREO-FIXED);
6. Install [dependencies](https://github.com/UZ-SLAMLab/ORB_SLAM3/tree/master);
7. Build ORB-SLAM3;
8. Prepare the [ROS 2 wrapper](https://github.com/zang09/ORB_SLAM3_ROS2);
9. Build the wrapper.

```bash
cd ~/ros2_ws/src
git clone https://github.com/martim-goncalves/hybrid_mapper_pkg.git
git clone https://github.com/martim-goncalves/point_cloud_accumulator_pkg.git
```


## Before anything else
```bash
sudo rm /usr/share/keyrings/ros-archive-keyring.gpg
```

```bash
curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key -o /usr/share/keyrings/ros-archive-keyring.gpg
```

```bash
apt update && apt upgrade -y && apt install -y build-essential git cmake libeigen3-dev libgl1-mesa-dev libegl-dev libwayland-dev libxkbcommon-dev wayland-protocols libc++-dev libepoxy-dev ninja-build libcanberra-gtk-module libcanberra-gtk3-module
```


## ORB-SLAM3
```bash
cd /opt
git clone https://github.com/zang09/ORB-SLAM3-STEREO-FIXED.git ORB_SLAM3
```

### Pangolin
```bash
# Get Pangolin
cd /opt
git clone --recursive https://github.com/stevenlovegrove/Pangolin.git
cd Pangolin

# Install dependencies (as described above, or your preferred method)
./scripts/install_prerequisites.sh recommended

# Build Pangolin - Building with tests resulted on a failed install
cmake -B build # -G Ninja -D BUILD_TESTS=ON
cmake --build build
cd build
ctest

# Install Pangolin system-wide
cmake ..
make -j$(nproc) 
sudo make install 

# Update lib path or the nodes won't find `libpango_windowing.so`
sudo ldconfig
```

### NumPy?
```bash
sudo apt update && apt install -y python3-pip python3-numpy
```

### Build ORB-SLAM3
```bash
cd /opt/ORB_SLAM3
chmod +x build.sh
./build.sh
```

### Install ROS 2 dependencies
```bash
sudo apt update && apt install -y ros-humble-vision-opencv ros-humble-message-filters
```

### Clone the package
```bash
cd ~/ros2_ws/src
git clone https://github.com/zang09/ORB_SLAM3_ROS2.git orbslam3_ros2
```

### Change lines
1. Change `CMakeLists.txt, line 5` to your own python site-packages path (see `python3 -m site` or source the workspace and check `echo $PYTHONPATH`);
2. Change `CMakeModules/FindORB_SLAM3.cmake` to your own ORB_SLAM3 path (e.g., `/opt/ORB_SLAM3`).

> NOTE: The path for the site-packages should probably correspond to the ROS 2 distro (e.g., `opt/ros/humble/lib/python3.10/site-packages/`).

### Build the package
```bash
cd ..
colcon build --symlink-install --packages-select orbslam3
```

If Sophus isn't found:
```bash
cd /opt/ORB_SLAM3/Thirdparty/Sophus/build
sudo make install
cd cd ~/ros2_ws
colcon build --symlink-install --packages-select orbslam3
```


## RTAB-Map
```bash
sudo add-apt-repository universe
sudo add-apt-repository multiverse
sudo apt update
sudo apt install libunwind-dev
sudo apt install ros-${ROS_DISTRO}-rtabmap-ros
```


## OctoMap-RT
1. Install the [OctoMap library](https://github.com/OctoMap/octomap) is installed.
2. Download [OptiX SDK 8.0.0](https://developer.nvidia.com/designworks/optix/downloads/legacy) from the official NVIDIA legacy versions.

```bash
cd /opt
sudo git clone https://github.com/GillesDebunne/libQGLViewer.git
cd libQGLViewer
mkdir build && cd build
cmake .. -DCMAKE_BUILD_TYPE=Release -DQT_VERSION=5
make -j$(nproc)
sudo make install
```

```bash
cd /opt
git clone https://github.com/OctoMap/octomap
cd ./octomap
mkdir build
cd build
cmake ..
make
```

```bash
sudo apt-get install libxinerama-dev libxcursor-dev
cd /opt/NVIDIA-OptiX-SDK-8.0.0-linux64-x86_64/SDK
mkdir build
cd build
cmake ..
make -j$(nproc)
```

```bash
cd /opt
git clone https://github.com/heajungmin/OctoMap-RT.git
```

Follow installation steps listed in the repository and adjust as necessary to library version changes.
