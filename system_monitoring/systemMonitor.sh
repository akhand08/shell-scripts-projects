#!/usr/bin/env bash

cpu_threshhold_alert() {

    usage=$1
    threshhold=5
    is_high=$(echo "$usage > $threshhold" | bc)
    if [[ is_high -eq 1 ]]; then
      echo "⚠️ CPU usage is high: $1%"
    fi
}

memory_threshhold_alert() {

    usage=$1
    threshhold=50
    is_high=$(echo "$usage > $threshhold" | bc)
    if [[ is_high -eq 1 ]]; then
      echo "⚠️ Memory usage is high: $1%"
    fi
}


disk_threshhold_alert() {

    usage=usage=$(echo $1 | tr -d '%')
    threshhold=40
    is_high=$(echo "$usage > $threshhold" | bc)
    if [[ is_high -eq 1 ]]; then
      echo "⚠️ DISK usage is high: $1%"
    fi
}

while true
do 
    echo "Checking System Stats at $(date)"

    # memory data

    mem_line=$(free | grep Mem)
    total_mem=$(echo "$mem_line" | awk '{print $2}')
    used_mem=$(echo "$mem_line" | awk '{print $3}')
    total_memory_usage=$(echo "scale=2; $used_mem*100/$total_mem" | bc)

    # cpu data
    cpu_info=$(top -bn1 | grep "%Cpu" )
    total_cpu_usage=$(echo "$cpu_info" | awk '{print $2 + $4 + $6 + $10 + $12 + $14 + $16}')

    # disk data
    disk_use_data=$(df | awk '{print $5}' | xargs) 
    total_disk_usage=$(echo "$disk_use_data" | grep "Use%" | awk '{print $3}')

    echo "--------------------------------------------"

    echo "CPU Usage:    $total_cpu_usage%"
    echo "Memory Usage:    $total_memory_usage%"
    echo "Disk Usage:    $total_disk_usage"

    cpu_threshhold_alert $total_cpu_usage
    memory_threshhold_alert $total_memory_usage
    disk_threshhold_alert $total_disk_usage

    echo "--------------------------------------------"

    



    sleep 60


    
done