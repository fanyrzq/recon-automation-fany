#!/bin/bash

# ==========================================
# Recon Automation Tool
# ==========================================

INPUT_FILE="../input/domains.txt"

OUTPUT_DIR="../output"
LOG_DIR="../logs"

ALL_SUBS="$OUTPUT_DIR/all-subdomains.txt"
LIVE_HOSTS="$OUTPUT_DIR/live.txt"

PROGRESS_LOG="$LOG_DIR/progress.log"
ERROR_LOG="$LOG_DIR/errors.log"

# ==========================================
# Create directories
# ==========================================

mkdir -p "$OUTPUT_DIR"
mkdir -p "$LOG_DIR"

# ==========================================
# Clear old output
# ==========================================

> "$ALL_SUBS"
> "$LIVE_HOSTS"

# ==========================================
# Logging start
# ==========================================

echo "===================================" | tee -a "$PROGRESS_LOG"
echo "[START] Recon started at $(date)" | tee -a "$PROGRESS_LOG"
echo "===================================" | tee -a "$PROGRESS_LOG"

# ==========================================
# Validate input file
# ==========================================

if [ ! -f "$INPUT_FILE" ]; then
    echo "[ERROR] domains.txt not found!" | tee -a "$ERROR_LOG"
    exit 1
fi

# ==========================================
# Check required tools
# ==========================================

for tool in subfinder httpx anew; do
    if ! command -v $tool &> /dev/null; then
        echo "[ERROR] $tool is not installed!" | tee -a "$ERROR_LOG"
        exit 1
    fi
done

# ==========================================
# Subdomain Enumeration
# ==========================================

while read -r domain; do

    # Skip empty line
    [[ -z "$domain" ]] && continue

    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Enumerating: $domain" \
    | tee -a "$PROGRESS_LOG"

    subfinder -d "$domain" -silent 2>>"$ERROR_LOG" \
    | anew "$ALL_SUBS" > /dev/null

done < "$INPUT_FILE"

# ==========================================
# Count subdomains
# ==========================================

TOTAL_SUBS=$(wc -l < "$ALL_SUBS")

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Total unique subdomains: $TOTAL_SUBS" \
| tee -a "$PROGRESS_LOG"

# ==========================================
# Live Host Checking (Optimized)
# ==========================================

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Checking live hosts..." \
| tee -a "$PROGRESS_LOG"

httpx \
-silent \
-title \
-status-code \
-threads 100 \
-timeout 5 \
-retries 1 \
< "$ALL_SUBS" \
2>>"$ERROR_LOG" \
| tee "$LIVE_HOSTS" > /dev/null

# ==========================================
# Final Statistics
# ==========================================

TOTAL_LIVE=$(wc -l < "$LIVE_HOSTS")

echo "===================================" | tee -a "$PROGRESS_LOG"
echo "[DONE] Recon finished at $(date)" | tee -a "$PROGRESS_LOG"
echo "Unique subdomains : $TOTAL_SUBS" | tee -a "$PROGRESS_LOG"
echo "Live hosts         : $TOTAL_LIVE" | tee -a "$PROGRESS_LOG"
echo "===================================" | tee -a "$PROGRESS_LOG"
