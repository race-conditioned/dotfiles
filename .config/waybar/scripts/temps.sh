#!/bin/bash

get_zone_temp() {
  local name="$1"
  local zone
  zone=$(grep -l "$name" /sys/class/thermal/thermal_zone*/type | head -n1)
  if [ -n "$zone" ]; then
    echo $(( $(cat "${zone%/type}/temp") / 1000 ))
  else
    echo 0
  fi
}
cpu=$(get_zone_temp "TCPU")
gpu=$(get_zone_temp "TCPU_PCI")
sys=$(get_zone_temp "iwlwifi_1")  # or "SEN3" if that gives a more realistic base temp

# CPU: good below 65, warm above 75
if [ "$cpu" -ge 75 ]; then
    cpucolor="#f38ba8"  # red
    cpuicon="🔥"
elif [ "$cpu" -ge 65 ]; then
    cpucolor="#f9e2af"  # yellow
    cpuicon="🌡"
else
    cpucolor="#a6e3a1"  # green
    cpuicon="❄️"
fi

# GPU: tends to run hotter, shift ranges up a bit
if [ "$gpu" -ge 85 ]; then
    gpucolor="#f38ba8"
    gpuicon="🔥"
elif [ "$gpu" -ge 75 ]; then
    gpucolor="#f9e2af"
    gpuicon="🌡"
else
    gpucolor="#a6e3a1"
    gpuicon="❄️"
fi

# System/ambient: much lower generally
if [ "$sys" -ge 70 ]; then
    syscolor="#f38ba8"
    sysicon="🔥"
elif [ "$sys" -ge 60 ]; then
    syscolor="#f9e2af"
    sysicon="🌡"
else
    syscolor="#a6e3a1"
    sysicon="❄️"
fi


# Waybar expects JSON
echo "{\"text\": \"<span color='$cpucolor'>$cpuicon CPU: ${cpu}°C</span> | <span color='$gpucolor'>$gpuicon GPU: ${gpu}°C</span> | <span color='$syscolor'>$sysicon SYS: ${sys}°C</span>\", \"tooltip\": \"CPU $cpu°C\\nGPU $gpu°C\\nSystem $sys°C\"}"
