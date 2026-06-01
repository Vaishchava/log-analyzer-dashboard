
#!/bin/bash

LOG_FILE="logs/app.log"
REPORT_FILE="reports/dashboard.html"

echo "====================== LOG ANALYZER ======================"

# Severity Counts
info_count=$(grep -c "INFO" "$LOG_FILE")
warning_count=$(grep -c "WARNING" "$LOG_FILE")
error_count=$(grep -c "ERROR" "$LOG_FILE")
critical_count=$(grep -c "CRITICAL" "$LOG_FILE")

echo "INFO: $info_count"
echo "WARNING: $warning_count"
echo "ERROR: $error_count"
echo "CRITICAL: $critical_count"

# Top Errors
echo -e "\n====================== TOP ERRORS ======================"

top_errors=$(grep "ERROR" "$LOG_FILE" \
    | awk '{print $2, $3}' \
    | sort \
    | uniq -c \
    | sort -nr \
    | head -3)

echo "$top_errors"

# Incident Detection
echo -e "\n====================== INCIDENTS ======================"

threshold=3
db_timeout_count=$(grep -c "Database timeout" "$LOG_FILE")

incident_message="No incidents detected"

if [ "$db_timeout_count" -ge "$threshold" ]
then
    incident_message="HIGH: Database timeout repeated $db_timeout_count times"
    echo "$incident_message"
else
    echo "No incidents detected"
fi

# Recent Failures
echo -e "\n====================== RECENT FAILURES ======================"

recent_failures=$(grep -E "ERROR|CRITICAL" "$LOG_FILE" | tail -5)

echo "$recent_failures"

# Generate HTML Dashboard
echo "Generating dashboard..."

echo "<html>" > "$REPORT_FILE"
echo "<head>" >> "$REPORT_FILE"
echo "<title>Log Dashboard</title>" >> "$REPORT_FILE"
echo "</head>" >> "$REPORT_FILE"

echo "<body>" >> "$REPORT_FILE"

echo "<h1>Log Dashboard</h1>" >> "$REPORT_FILE"

echo "<h2>Severity Summary</h2>" >> "$REPORT_FILE"
echo "<p>INFO: $info_count</p>" >> "$REPORT_FILE"
echo "<p>WARNING: $warning_count</p>" >> "$REPORT_FILE"
echo "<p>ERROR: $error_count</p>" >> "$REPORT_FILE"
echo "<p>CRITICAL: $critical_count</p>" >> "$REPORT_FILE"

echo "<h2>Top Errors</h2>" >> "$REPORT_FILE"
echo "<pre>$top_errors</pre>" >> "$REPORT_FILE"

echo "<h2>Incidents</h2>" >> "$REPORT_FILE"
echo "<p>$incident_message</p>" >> "$REPORT_FILE"

echo "<h2>Recent Failures</h2>" >> "$REPORT_FILE"
echo "<pre>$recent_failures</pre>" >> "$REPORT_FILE"

echo "</body>" >> "$REPORT_FILE"
echo "</html>" >> "$REPORT_FILE"

echo -e "\nDashboard generated successfully!"
echo "Location: $REPORT_FILE"
