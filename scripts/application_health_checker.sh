
#!/bin/bash

# Application Health Checker
# AccuKnox DevOps Trainee Assessment

URL="${1:-http://localhost:4499}"

LOG_FILE="$(dirname "$0")/../logs/application_health.log"

mkdir -p "$(dirname "$LOG_FILE")"

# Check application HTTP status
HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" \
    --connect-timeout 5 --max-time 10 "$URL")

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

# Determine application status
if [[ "$HTTP_STATUS" =~ ^[23][0-9][0-9]$ ]]; then
    STATUS="UP"
    MESSAGE="Application is running successfully"
else
    STATUS="DOWN"
    MESSAGE="Application is unavailable or returned an unsuccessful HTTP status"
fi

# Display result
echo "$TIMESTAMP - $STATUS - URL: $URL - HTTP Status: $HTTP_STATUS"
echo "$TIMESTAMP - $STATUS - URL: $URL - HTTP Status: $HTTP_STATUS - $MESSAGE" >> "$LOG_FILE"

