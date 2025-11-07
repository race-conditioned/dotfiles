#!/bin/bash

# Detect active interface
INTERFACE=$(ip route get 8.8.8.8 2>/dev/null | awk '{for(i=1;i<=NF;i++) if ($i=="dev") print $(i+1)}')

# Default fallback
[ -z "$INTERFACE" ] && INTERFACE="wlan0"

# Read old values
RX1=$(cat /sys/class/net/$INTERFACE/statistics/rx_bytes)
TX1=$(cat /sys/class/net/$INTERFACE/statistics/tx_bytes)
sleep 1
RX2=$(cat /sys/class/net/$INTERFACE/statistics/rx_bytes)
TX2=$(cat /sys/class/net/$INTERFACE/statistics/tx_bytes)

# Calculate difference
RXBPS=$((RX2 - RX1))
TXBPS=$((TX2 - TX1))

# Convert to human-readable (KB/s or MB/s)
function format_speed() {
    local value=$1
    if [ $value -lt 1024 ]; then
        echo "${value} B/s"
    elif [ $value -lt 1048576 ]; then
        echo "$(awk "BEGIN {printf \"%.1f\", $value/1024}") KB/s"
    else
        echo "$(awk "BEGIN {printf \"%.1f\", $value/1048576}") MB/s"
    fi
}

RX_HUMAN=$(format_speed $RXBPS)
TX_HUMAN=$(format_speed $TXBPS)

# Output JSON for Waybar
echo "{\"text\": \"🌐 🢳 ${RX_HUMAN} ⤊ ${TX_HUMAN}\", \"tooltip\": \"$INTERFACE\nDown: ${RX_HUMAN}\nUp: ${TX_HUMAN}\"}"
