#!/bin/bash

# Этот фай должен лежать в /usr/local/bin/

LOG_FILE="/var/log/monitoring.log"
TARGET_URL="https://test.com/monitoring/test/api"
PID_FILE="/var/run/test.pid"

# Проверка, запущен ли процесс
pid=$(pgrep -x "test")

if [ -n "$pid" ]; then
    # Процесс запущен
    # Проверка был ли перезапуск
    if [ -f "$PID_FILE" ]; then
        old_pid=$(cat "$PID_FILE")
        if [ "$old_pid" != "$pid" ]; then
            echo "$(date '+%Y-%m-%d %H:%M:%S') - Процесс test перезапущен (старый PID=$old_pid, новый PID=$pid)" >> "$LOG_FILE"
        fi
    fi
    echo "$pid" > "$PID_FILE"

    # Пингуем мониторинговый сервер
    curl -s -o /dev/null -w "%{http_code}" "$TARGET_URL" | grep -q "200"
    if [ $? -ne 0 ]; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') - Сервер мониторинга недоступен" >> "$LOG_FILE"
    fi

else
    # Процесс не запущен
    echo "$(date '+%Y-%m-%d %H:%M:%S') - Процесс test не запущен" >> "$LOG_FILE"
    #Удаляем старый PID, чтобы скрипт не подумал, что мы перезапустили скрипт
    rm -f "$PID_FILE"
fi
