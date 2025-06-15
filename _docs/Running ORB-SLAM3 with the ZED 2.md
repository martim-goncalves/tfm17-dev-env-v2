# Running ORB-SLAM3 with the ZED 2

## Calibration
For ORB‑SLAM3 stereo (pinhole) setups like your ZED 2, you should use rectified images and simplify the calibration file accordingly. Where in normal cameras (or especially fisheye) we would let ORB-SLAM3 perform the rectification, the ZED SDK and ROS 2 wrapper already do it for us. Accordingly, we set `doRectify=false` to skip rectification, leaving only intrinsic parameters in the calibration YAML.

```yaml
%YAML:1.0
# Camera type
Camera.type: "Pinhole"

# Image resolution (match your ZED stream)
Camera.width: 1280
Camera.height: 720

# Intrinsics from ZED calibration
Camera.fx: 700.0
Camera.fy: 700.0
Camera.cx: 640.0
Camera.cy: 360.0

# No distortion (already rectified)
Camera.k1: 0.0
Camera.k2: 0.0
Camera.p1: 0.0
Camera.p2: 0.0
Camera.k3: 0.0

# Stereo baseline (in meters)
Camera.b: 0.12

# Vocabulary file path and other sections...
```

## Topic Remappings
```bash
# Mono
/camera         -> /zed/zed_node/rgb/image_rect_color

# RGB-D
/camera/rgb     -> /zed/zed_node/rgb/image_rect_color
/camera/depth   -> /zed/zed_node/depth/depth_registered

# Stereo
/camera/left    -> /zed/zed_node/left/image_rect_color
/camera/right   -> /zed/zed_node/right/image_rect_color

# Stereo Inertial
/imu            -> /zed/zed_node/imu/data
/camera/left    -> /zed/zed_node/left/image_rect_color
/camera/right 	-> /zed/zed_node/right/image_rect_color
```

## Run Command
The code block below shows how to remap topics using the command line. 

```bash
ros2 run orbslam3 mono \
    /root/ros2_ws/src/orbslam3_ros2/vocabulary/ORBvoc.txt /root/ros2_ws/src/orbslam3_ros2/config/stereo-inertial/zed2.yaml false --ros-args \
    --remap /camera:=/zed/zed_node/rgb/image_rect_color 
```

```bash
ros2 run orbslam3 stereo \
    /root/ros2_ws/src/orbslam3_ros2/vocabulary/ORBvoc.txt /root/ros2_ws/src/orbslam3_ros2/config/rgb-d/TUM3.yaml false --ros-args \
    --remap /camera/left:=/zed/zed_node/left/image_rect_color \
    --remap /camera/right:=/zed/zed_node/right/image_rect_color
```

```bash
ros2 run orbslam3 stereo-inertial \
  /root/ros2_ws/src/orbslam3_ros2/vocabulary/ORBvoc.txt /root/ros2_ws/src/orbslam3_ros2/config/stereo-inertial/zed2.yaml false --ros-args \
  --remap /camera/left:=/zed/zed_node/left/image_rect_gray \
  --remap /camera/right:=/zed/zed_node/right/image_rect_gray \
  --remap /imu:=/zed2/zed_node/imu/data \
  --log-level DEBUG
```
