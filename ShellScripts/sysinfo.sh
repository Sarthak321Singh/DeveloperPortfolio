
#!/bin/bash

# System Information Script
# DeveloperPortfolio Project

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="

echo ""
echo "1. USER INFORMATION"
echo "Username: $USER"
echo "Hostname: $(hostname)"

echo ""
echo "2. OPERATING SYSTEM"
cat /etc/os-release | grep PRETTY_NAME

echo ""
echo "3. KERNEL INFORMATION"
uname -r

echo ""
echo "4. SYSTEM UPTIME"
uptime -p

echo ""
echo "5. CPU INFORMATION"
lscpu | grep -E 'Model name|CPU\(s\)|Core\(s\) per socket'

echo ""
echo "6. MEMORY INFORMATION"
free -h

echo ""
echo "7. DISK INFORMATION"
df -h

echo ""
echo "=================================="
echo "   SYSTEM REPORT COMPLETED"
echo "=================================="
