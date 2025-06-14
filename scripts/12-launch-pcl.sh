#!/bin/bash
bash ./02-attach.sh
ros2 launch point_cloud_accumulator_pkg point_cloud_accumulator.launch.py min_points_thr:=1000 max_points_thr:=100000 enable_logging:=true
