# 1. Check if log file exists
if [ -f "app.log" ]; then
    echo "✅ Log file found"
else
    echo "❌ Log file not found"
    exit 1
fi

# 2. Count errors
error_count=$(grep -c "ERROR" app.log)
echo "🚨 Found $error_count errors in app.log"

# 3. Create backup with timestamp
timestamp=$(date +"%Y%m%d_%H%M%S")
cp app.log backup_app_$timestamp.log
echo "📂 Backup created: backup_app_$timestamp.log"

# 4. Check internet connection
ping -c 1 google.com > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "🌍 Internet is working"
else
    echo "❌ No internet connection"
fi
