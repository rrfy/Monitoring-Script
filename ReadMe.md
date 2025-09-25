## 1. Расположение файлов
*   monitor_test.sh в /usr/local/bin/monitor_test.sh
*   monitor_test.service и monitor_test.timer в /etc/systemd/system/

## 2. Активация

```bash
# Дать права на выполнение скрипта
chmod +x /usr/local/bin/monitor_test.sh

systemctl daemon-reload

systemctl enable --now monitor_test.timer
```