#!/bin/bash

echo "=== MiniCorp Service Watch ==="
echo "Time: $(date)"
echo ""

for service in nginx postgresql minicorp-api; do
    STATUS=$(systemctl is-active $service 2>/dev/null)
    PID=$(systemctl show --property=MainPID --value $service 2>/dev/null)
    
    if [ "$STATUS" = "active" ]; then
        echo "✅ $service is RUNNING (PID: $PID)"
    else
        echo "❌ $service is $STATUS"
    fi
done

echo ""
echo "Memory usage by service processes:"
ps aux | grep -E "nginx|postgres|gunicorn" | grep -v grep | awk '{print $11, $4"%", $6"KB"}'
