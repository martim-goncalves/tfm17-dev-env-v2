#!/bin/bash
bash ./02-attach.sh
ros2 launch zed_wrapper zed_camera.launch.py camera_model:=zed2
