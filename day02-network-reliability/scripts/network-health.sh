#!/bin/bash

# Day 02 - SRE Network Reliability Checker

# Configuration
TARGET="google.com"
WEBSITE="https://google.com"
PORTS=(22 80 443)

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo "========================================"
echo "       SRE NETWORK HEALTH CHECKER"
echo "========================================"

# 1. Internet connectivity
echo ""
echo "[1] INTERNET CONNECTIVITY"

if ping -c 2 -W 3 "$TARGET" > /dev/null 2>&1; then
    echo -e "${GREEN}PASS: Internet connectivity available${NC}"
else
    echo -e "${RED}FAIL: Ping connectivity failed${NC}"
fi

# 2. DNS resolution
echo ""
echo "[2] DNS RESOLUTION"

if command -v getent > /dev/null && getent ahosts "$TARGET" > /dev/null 2>&1; then
    echo -e "${GREEN}PASS: DNS resolution successful${NC}"
    getent ahosts "$TARGET" | head -1
else
    echo -e "${RED}FAIL: DNS resolution failed${NC}"
fi

# 3. HTTP connectivity and response time
echo ""
echo "[3] HTTP CONNECTIVITY"

if command -v curl > /dev/null; then
    response=$(curl -sS -o /dev/null \
        --connect-timeout 5 \
        --max-time 10 \
        -w "%{http_code} %{time_total}" \
        "$WEBSITE" 2>/dev/null)

    if [ $? -eq 0 ]; then
        status=$(echo "$response" | awk '{print $1}')
        response_time=$(echo "$response" | awk '{print $2}')

        echo -e "${GREEN}PASS: HTTP request successful${NC}"
        echo "HTTP Status: $status"
        echo "Response Time: ${response_time}s"
    else
        echo -e "${RED}FAIL: Website is unreachable${NC}"
    fi
else
    echo -e "${YELLOW}WARNING: curl is not installed${NC}"
fi

# 4. Network interface
echo ""
echo "[4] NETWORK INTERFACE"

ip -brief addr

# 5. Default gateway
echo ""
echo "[5] DEFAULT GATEWAY"

gateway=$(ip route | awk '/default/ {print $3; exit}')

if [ -n "$gateway" ]; then
    echo "Gateway: $gateway"

    if ping -c 2 -W 2 "$gateway" > /dev/null 2>&1; then
        echo -e "${GREEN}PASS: Gateway reachable${NC}"
    else
        echo -e "${YELLOW}WARNING: Gateway ping failed${NC}"
    fi
else
    echo -e "${RED}FAIL: No default gateway found${NC}"
fi

# 6. Port monitoring
echo ""
echo "[6] IMPORTANT LOCAL LISTENING PORTS"

for port in "${PORTS[@]}"; do
    if ss -lnt | awk -v p="$port" '
        NR > 1 {
            address=$4
            if (address ~ (":" p "$")) found=1
        }
        END { exit !found }
    '; then
        echo -e "${GREEN}PORT $port: LISTENING${NC}"
    else
        echo -e "${YELLOW}PORT $port: NOT LISTENING${NC}"
    fi
done

echo ""
echo "========================================"
echo "       NETWORK CHECK COMPLETED"
echo "========================================"
