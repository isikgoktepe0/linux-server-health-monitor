
#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
TODAY=$(date +%F)
LOG_FILE="logs/system-health-$TODAY.log"

mkdir -p logs 

exec >> "$LOG_FILE" 2>&1


# DOSYA KONTROLÜ
if [ -f "check-count.txt" ]; then
    echo "Dosya mevcut."
else
    echo "Dosya bulunamadı, oluşturuyorum."
    touch check-count.txt
    echo "Oluşturuldu."
fi

####################
#last-check-date.txtkonrtolü#
##############
if [ -f "last-check-date.txt" ]; then
    echo "Dosya  last-check  mevcut."
else
    echo "Dosya bulunamadı, hazırlıyorum."
    touch last-check-date.txt
    echo "Hazır."
    echo "$TODAY" > last-check-date.txt
	echo "0" > check-count.txt

fi



# 2. TARİH KONTROLÜ
TODAY=$(date +%F)
LAST_DATE=$(cat last-check-date.txt)

if [ "$TODAY" = "$LAST_DATE" ]; then
    echo "Gün değişmedi."
else
    echo "Yeni gün başladı."
    echo "0" > check-count.txt
	echo "$TODAY" > last-check-date.txt

fi

CHECK=$(cat check-count.txt)
 if [[ "$CHECK" =~ ^[0-9]+$ ]]; then
    echo "Sayaç verisi geçerli."
else
    echo "Sayaç verisi hatalı, sıfırlanıyor."
    CHECK=0
fi



CHECK=$((CHECK + 1))
echo "$CHECK" > check-count.txt
echo "===== CHECK   #$CHECK ====="
echo "DEBUG: CHECK=$CHECK USER=$USER TIME=$(date)" >> /home/k/devops-lab/01-linux/health-check/debug.log


# ==============================
#      CHECK  #$CHECK
# ==============================
   



echo "Time: $(date)"
echo "CPU Cores: $(nproc)"
STATUS=0
###################### 
#CPU  CHECK#
###############
CPU_IDLE=$(top -bn1 | grep "%Cpu" | awk '{print $8}' | cut -d',' -f1)
CPU_USAGE=$((100 - CPU_IDLE))


echo "CPU Usage: $CPU_USAGE"

if [ "$CPU_USAGE" -le 40 ]; then

    echo "CPU-STATUS: OK"

elif [ "$CPU_USAGE" -le 80 ]; then

    echo "CPU-STATUS: CAREFUL"

    if [ "$STATUS" -lt 2 ]; then
        STATUS=1
    fi

else

    echo "CPU-STATUS: CRITICAL"
    STATUS=2

fi


# ==============================
# RAM CHECK
# ==============================

TOTAL_RAM=$(free | awk 'NR==2 {print $2}')
AVAILABLE_RAM=$(free | awk 'NR==2 {print $7}')
RAM_USAGE=$(( (TOTAL_RAM - AVAILABLE_RAM) * 100 / TOTAL_RAM ))
USED_RAM=$((TOTAL_RAM - AVAILABLE_RAM))

echo "RAM Used: $USED_RAM  / $TOTAL_RAM " 
echo "RAM Usage: $RAM_USAGE%"

if [ "$RAM_USAGE" -le 40 ]; then

    echo "RAM-STATUS: OK"

elif [ "$RAM_USAGE" -le 80 ]; then

    echo "RAM-STATUS: CAREFUL"

    if [ "$STATUS" -lt 2 ]; then
      
      STATUS=1
    fi

else

    echo "RAM-STATUS: CRITICAL"
    STATUS=2

fi


# ==============================
# DISK CHECK
# ==============================

DISK_USAGE=$(df -h / | tail -1 | awk '{print $5}' | awk -F'%' '{print $1}')

echo "Disk Usage: $DISK_USAGE%"

if [ "$DISK_USAGE" -le 30 ]; then

    echo "DISK-STATUS: OK"

elif [ "$DISK_USAGE" -le 80 ]; then

    echo "DISK-STATUS: CAREFUL"

    if [ "$STATUS" -lt 2 ]; then
        STATUS=1
    fi

else

    echo "DISK-STATUS: CRITICAL"
    STATUS=2


fi


# ==============================
# OTHER SYSTEM INFORMATION
# ==============================

echo "Uptime: $(uptime -p)"
echo "Current User: $(whoami)"

RUNNING_SERVICES=$(systemctl list-units --type=service --state=running --no-pager | grep -c service)

echo "Running Services: $RUNNING_SERVICES"
echo "Home Directory Usage: $(du -sh ~ | awk '{print $1}')"


# ==============================
# FINAL SYSTEM STATUS
# ==============================

echo "------------------------------"

if [ "$STATUS" -eq 0 ]; then

    echo "SYSTEM STATUS: OK"

elif [ "$STATUS" -eq 1 ]; then

    echo "SYSTEM STATUS: CAREFUL"

else

    echo "SYSTEM STATUS: CRITICAL"

fi

echo "=============================="

exit "$STATUS"
```
#######################
#########LOGS#####

if [ -d "logs" ]; then
    echo "Dosya mevcut."
else
    echo "Dosya bulunamadı, oluşturuyorum."
    mkdir -p  logs
    echo "Oluşturuldu."
fi

echo "Test kaydı" >> "$LOG_FILE"





