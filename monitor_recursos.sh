#!/bin/bash

LOGFILE="$HOME/monitor.log"

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2)}')
RAM=$(free | awk '/Mem:/ {print int($3/$2 * 100)}')
DISCO=$(df / | awk 'END {print int($5)}')

FECHA=$(date "+%Y-%m-%d %H:%M:%S")

if [ "$CPU" -gt 80 ]; then
    echo "[$FECHA] ALERTA CPU: $CPU%" >> $LOGFILE
fi

if [ "$RAM" -gt 80 ]; then
    echo "[$FECHA] ALERTA RAM: $RAM%" >> $LOGFILE
fi

if [ "$DISCO" -gt 90 ]; then
    echo "[$FECHA] ALERTA DISCO: $DISCO%" >> $LOGFILE
fi
