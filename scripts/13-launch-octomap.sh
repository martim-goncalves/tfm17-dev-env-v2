#!/bin/bash
bash ./02-attach.sh
ros2 launch hybrid_mapper_pkg hybrid_mapper.launch.py fused_cloud_topic:=/accumulator/cloud_frame resolution_m:=0.05 enable_logging:=true
