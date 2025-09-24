#!/usr/bin/env bash

# Total CPU usage = us + sy + ni + wa + hi + si

# mem_line=$(free | grep Mem)
# available_mem=$(echo "$mem_line" | awk '{print $7}')
# total_mem=$(echo "$mem_line" | awk '{print $2}')
# used_mem=$(echo "$mem_line" | awk '{print $3}')
# cpu_info=$(top -bn1 | grep "%Cpu" )
# cpu_usage=$(echo "$cpu_info" | awk '{print $2 + $4 + $6 + $10 + $12 + $14 + $16}')

# mem_usage=$((used_mem*100/total_mem))
# mem_usage=$(echo "scale=2; $used_mem*100/$total_mem" | bc)


# # disk memory

# disk_use_data=$(df | awk '{print $5}' | xargs) 
# total_disk_usage=$(echo "$disk_use_data" | grep "Use%" | awk '{print $3}')


# echo $mem_line
# echo $available_mem
# echo "Memory Usage: " $mem_usage

# echo $cpu_usage

# echo "Disk Use Data: $disk_use_data"
# echo "Total Disk Use: $total_disk_usage"

while true
do 
    echo "Checking System Stats at $date"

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



    sleep 60


    
done