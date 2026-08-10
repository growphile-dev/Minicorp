#!/bin/bash

LOG_DIR="/home/zeeshan-riaz/minicorp-rebuild/logs"
REPORT_FILE="$LOG_DIR/system-report-$(date +%Y%m%d-%H%M).log"

mkdir -p "$LOG_DIR"

echo "========================================" >> "$REPORT_FILE"
echo "   MINICORP SYSTEM REPORT" >> "$REPORT_FILE"
echo "   Generated: $(date)" >> "$REPORT_FILE"
echo "   Hostname: $(hostname)" >> "$REPORT_FILE"
echo "========================================" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "--- SYSTEM UPTIME ---" >> "$REPORT_FILE"
uptime >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "--- CPU USAGE ---" >> "$REPORT_FILE"
top -bn1 | grep "Cpu(s)" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "--- MEMORY USAGE ---" >> "$REPORT_FILE"
free -h >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "--- DISK USAGE ---" >> "$REPORT_FILE"
df -h | grep -E "Filesystem|/dev/" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "--- RUNNING SERVICES ---" >> "$REPORT_FILE"
systemctl is-active nginx postgresql minicorp-api >> "$REPORT_FILE" 2>&1
echo "" >> "$REPORT_FILE"

echo "--- NETWORK CONNECTIONS ---" >> "$REPORT_FILE"
ss -tuln | grep -E "80|5000|5432" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "Report saved to: $REPORT_FILE"
