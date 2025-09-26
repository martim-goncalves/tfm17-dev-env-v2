# Bash Command Cheatsheet

## Running Nodes


### Stereolabs' ZED Camera Wrapper (ZED 2)
```bash
ros2 launch zed_wrapper zed_camera.launch.py camera_model:=zed2
```

### Recording and Playing a rosbag2
```bash
ros2 topic list | grep /zed
```

Removed topics:
- /zed/zed_node/stereo/image_rect_color
- /zed/zed_node/depth/depth_registered

```bash
ros2 bag record -o zed_bag \
  /zed/zed_node/point_cloud/cloud_registered \
  /zed/zed_node/imu/data \
  /zed/zed_node/path_map \
  /zed/zed_node/rgb/image_rect_color \
  /zed/zed_node/right/image_rect_color \
  /tf \
  /tf_static \
  --storage sqlite3 \
  --max-bag-size 10240
```

```bash
ros2 bag info zed_bag
```

```bash
ros2 bag play zed_bag --clock
```

> NOTE: Add the `use_sim_time:=true` parameter to nodes listening to the replay!

```bash
rviz2 --ros-args -p use_sim_time:=true
```


### ⛅ Point Cloud Accumulator Node
Building the package:
```bash
colcon build --packages-select point_cloud_accumulator_pkg && \
    source install/setup.bash
```

Running the node with custom parameters (e.g. min/max point threshold for interpolation):
```bash
ros2 launch point_cloud_accumulator_pkg point_cloud_accumulator.launch.py min_points_thr:=1000 max_points_thr:=100000 enable_logging:=true save_interval_seconds:=90
```


### Colored Octomap Node
```bash
colcon build --packages-select hybrid_mapper_pkg && \
    source install/setup.bash
```

```bash
ros2 launch hybrid_mapper_pkg hybrid_mapper.launch.py fused_cloud_topic:=/accumulator/cloud_frame resolution_m:=0.05 enable_logging:=true save_interval_seconds:=90
```


### RTAB-Map
```bash
ros2 launch rtabmap_launch rtabmap.launch.py rtabmap_args:="--delete_db_on_start" \
  stereo:=true \
  subscribe_depth:=false \
  subscribe_stereo:=true \
  approx_sync:=false \
  frame_id:=zed_left_camera_optical_frame \
  left_image_topic:=/zed/zed_node/left/image_rect_color \
  right_image_topic:=/zed/zed_node/right/image_rect_color \
  left_camera_info_topic:=/zed/zed_node/left/camera_info \
  right_camera_info_topic:=/zed/zed_node/right/camera_info \
  depth_topic:=/zed/zed_node/depth/depth_registered \
  odom_topic:=zed/zed_node/odom \
  rtabmap_viz:=true \
  use_sim_time:=true
```

```bash
rviz2 --ros-args --remap use_sim_time:=true
```
