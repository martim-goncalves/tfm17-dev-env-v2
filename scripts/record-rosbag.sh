#!/bin/bash
# record-rosbag.sh
# Usage: ./record-rosbag.sh <bag_prefix> <max_gb>

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <bag_prefix> <max_gb>"
    exit 1
fi

BAG_PREFIX="$1"
MAX_GB="$2"

# Start ros2 bag record in background
ros2 bag record -o "$BAG_PREFIX" \
  /zed/zed_node/point_cloud/cloud_registered \
  /zed/zed_node/imu/data \
  /zed/zed_node/path_map \
  /zed/zed_node/rgb/image_rect_color \
  /zed/zed_node/right/image_rect_color \
  /tf \
  /tf_static &

BAG_PID=$!
echo "Started ros2 bag record with PID $BAG_PID"

# Monitor the folder size
while true; do
    # Calculate total folder size in GB
    SIZE_GB=$(du -sBG "$BAG_PREFIX"* 2>/dev/null | awk '{sum += $1} END {print sum}' | sed 's/G//')
    SIZE_GB=${SIZE_GB:-0}  # fallback to 0 if empty

    if [ "$SIZE_GB" -ge "$MAX_GB" ]; then
        echo "Folder reached ~$SIZE_GB GB (limit $MAX_GB GB), stopping recording..."
        kill -SIGINT $BAG_PID
        wait $BAG_PID
        echo "Recording stopped."
        break
    fi

    sleep 5
done
