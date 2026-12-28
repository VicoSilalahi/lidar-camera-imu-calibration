#!/usr/bin/env bash
# Start the Stereolabs ZED 2i ROS 2 publisher (left RGB color stream).
set -euo pipefail

readonly ROS_SETUP="/opt/ros/jazzy/setup.bash"
readonly ZED_SETUP="${ZED_WS:-${HOME}/zed_ws}/install/setup.bash"

if [[ ! -r "${ROS_SETUP}" ]]; then
  echo "ROS 2 Jazzy setup is missing: ${ROS_SETUP}" >&2
  exit 1
fi
if [[ ! -r "${ZED_SETUP}" ]]; then
  echo "ZED ROS 2 workspace setup is missing: ${ZED_SETUP}" >&2
  exit 1
fi

set +u
# shellcheck disable=SC1090
source "${ROS_SETUP}"
# shellcheck disable=SC1090
source "${ZED_SETUP}"
set -u

exec ros2 launch zed_wrapper zed_camera.launch.py \
  camera_model:=zed2i \
  camera_name:=zed \
  grab_resolution:=HD720 \
  grab_frame_rate:=30
