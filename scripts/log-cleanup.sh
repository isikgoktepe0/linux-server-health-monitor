
#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
# Tarih ve log dosyası
TODAY=$(date +%F)
LOG_FILE="logs/log-cleanup-$TODAY.log"

# Log klasörünü oluştur
mkdir -p logs

# Bütün çıktıları günlük log dosyasına yönlendir
exec >> "$LOG_FILE" 2>&1

echo "===== LOG CLEANUP STARTED ====="
echo "Time: $(date)"

# Log klasörünü kontrol et
if [ ! -d "logs" ]; then
    echo "Log klasörü bulunamadı."
    exit 1
fi

# 10 günden eski logları bul
OLD_LOGS=$(find logs/ -type f -name "*.log" -mtime +10)

# Silinen dosya sayacı
DELETED_COUNT=0
FAILED_COUNT=0
# Eski dosya bulunamadıysa
if [ -z "$OLD_LOGS" ]; then
    echo "Temizlenecek eski log bulunamadı."
    echo "Toplam silinen dosya: $DELETED_COUNT"
    exit 0
fi

# Dosyaları tek tek sil
while IFS= read -r FILE; do
    echo "Siliniyor: $FILE"

    if rm -- "$FILE"; then
        echo "Başarıyla silindi: $FILE"
        DELETED_COUNT=$((DELETED_COUNT + 1))
    else
        echo "Silme başarısız: $FILE"
	FAILED_COUNT=$((FAILED_COUNT + 1))
    fi

done <<< "$OLD_LOGS"

# Temizlik raporu
echo "------------------------------"
echo "Başarısız silme sayısı: $FAILED_COUNT"
echo "Toplam silinen dosya: $DELETED_COUNT"
echo "Log temizliği tamamlandı."
echo "===== LOG CLEANUP FINISHED ====="

if [ "$FAILED_COUNT" -gt 0 ]; then
    echo "Temizlik tamamlandı ancak bazı dosyalar silinemedi."
    exit 1
else
    echo "Log temizliği başarıyla tamamlandı."
    exit 0
fi
