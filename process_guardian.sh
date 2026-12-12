#!/bin/bash

while true; do
    clear
    echo "===== PROCESS GUARDIAN ====="
    echo "1. View Processes"
    echo "2. View RAM Usage"
    echo "3. View Disk Usage"
    echo "4. View Recent Events"
    echo "5. Exit"
    read -rp "Choose option: " choice

    case "$choice" in
        1)
            ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -20
            ;;
        2)
            free -h
            ;;
        3)
            df -h
            ;;
        4)
            if [ -f guardian.log ]; then
                tail -20 guardian.log
            else
                echo "No events logged yet."
            fi
            ;;
        5)
            echo "Process Guardian closed."
            exit 0
            ;;
        *)
            echo "Invalid option."
            ;;
    esac

    echo "Viewed option $choice at $(date)" >> guardian.log
    read -rp "Press Enter to continue..."
done
