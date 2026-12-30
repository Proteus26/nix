# Runs a command with WLR_DRM_DEVICES ordered for the current outputs:
# NVIDIA first when an external display is plugged in, Intel otherwise.
{ pkgs }:

pkgs.writeShellScriptBin "with-drm-devices" ''
  order="/dev/dri/intel-igpu:/dev/dri/nvidia-dgpu"
  for status in /sys/bus/pci/devices/0000:01:00.0/drm/card*/card*-*/status; do
    if [ "$(cat "$status" 2>/dev/null)" = connected ]; then
      order="/dev/dri/nvidia-dgpu:/dev/dri/intel-igpu"
      break
    fi
  done
  export WLR_DRM_DEVICES="$order"
  exec "$@"
''
