#!/bin/bash

# Network Health Check Script for Git Bash (Windows)
REPORT_FILE="network_report.txt"

# Function to log output
log() {
    echo -e "$1" | tee -a "$REPORT_FILE"
}

# Clear previous report
> "$REPORT_FILE"

log "=========================================="
log "       NETWORK HEALTH CHECK REPORT        "
log "=========================================="

# 1. Display Server Information
log "\n1. SERVER INFORMATION"
log "------------------------------------------"
log "Hostname: $(hostname)"
log "Current User: $(whoami)"
log "Date and Time: $(date)"

# 2. Display Network Information
log "\n2. NETWORK INFORMATION"
log "------------------------------------------"
IP_ADDR=$(ipconfig | grep "IPv4 Address" | head -n1 | awk -F': ' '{print $2}' | tr -d '\r')
log "IP Address: ${IP_ADDR:-N/A}"

GATEWAY=$(ipconfig | grep "Default Gateway" | head -n1 | awk -F': ' '{print $2}' | tr -d '\r')
log "Default Gateway: ${GATEWAY:-N/A}"

DNS_SERVERS=$(ipconfig /all | grep "DNS Servers" | head -n1 | awk -F': ' '{print $2}' | tr -d '\r')
log "DNS Server: ${DNS_SERVERS:-N/A}"

# 3. Check Internet Connectivity
log "\n3. INTERNET CONNECTIVITY CHECK"
log "------------------------------------------"
if ping -n 1 8.8.8.8 &> /dev/null; then
    log "Internet Connectivity: UP"
else
    log "Internet Connectivity: DOWN"
fi

# 4. Check DNS Resolution
log "\n4. DNS RESOLUTION CHECK"
log "------------------------------------------"
if nslookup google.com &> /dev/null; then
    log "DNS Resolution: WORKING"
else
    log "DNS Resolution: FAILED"
fi

# 5. Check Website Availability
log "\n5. WEBSITE AVAILABILITY CHECK"
log "------------------------------------------"
WEBSITES=("google.com" "github.com" "amazon.com")

for site in "${WEBSITES[@]}"; do
    if curl -s --head --request GET "$site" --connect-timeout 5 &> /dev/null; then
        log "$site : UP"
    else
        log "$site : DOWN"
    fi
done

log "\n=========================================="
log "Report generated: $REPORT_FILE"
log "=========================================="
