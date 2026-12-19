
#!/bin/sh

# MIFTA HOTSPOT CLOUD Router Heartbeat
# OpenWrt prototype agent

API_URL="https://YOUR-WORKER-URL.workers.dev/api/health"
ROUTER_NAME="$(uci get system.@system[0].hostname 2>/dev/null || hostname)"
TIME_NOW="$(date '+%Y-%m-%d %H:%M:%S')"

if command -v curl >/dev/null 2>&1; then
    RESULT=$(curl -s --connect-timeout 10 "$API_URL")
elif command -v wget >/dev/null 2>&1; then
    RESULT=$(wget -q -T 10 -O - "$API_URL")
else
    echo "Error: curl or wget required"
    exit 1
fi

if [ -n "$RESULT" ]; then
    echo "MIFTA HOTSPOT CLOUD API is reachable"
    echo "Router: $ROUTER_NAME"
    echo "Time: $TIME_NOW"
    echo "$RESULT"
else
    echo "Cloud API unreachable"
    exit 1
fi
