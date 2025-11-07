#!/bin/bash
# Show NVIDIA GPU usage + memory with dynamic class for CSS styling

read -r gpu_util mem_used mem_total < <(
  nvidia-smi --query-gpu=utilization.gpu,memory.used,memory.total \
             --format=csv,noheader,nounits |
  awk -F, '{print $1, $2, $3}'
)

# Decide which class to use based on load
if   [ "$gpu_util" -ge 90 ]; then
  class="critical"
elif [ "$gpu_util" -ge 70 ]; then
  class="warning"
else
  class="normal"
fi

# Output JSON for Waybar
echo "{\"text\": \"󰍛 ${gpu_util}% ${mem_used}/${mem_total}MiB\", \"class\": \"gpu $class\"}"

