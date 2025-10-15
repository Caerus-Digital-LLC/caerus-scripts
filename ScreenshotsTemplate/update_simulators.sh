#!/bin/bash

# Script to update Fastfile with available App Store screenshot simulators
# Looks for simulators with names starting with: 1_AS, 2_AS, 3_AS, 4_AS, 5_AS, 6_AS

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Fastfile path relative to script location
FASTFILE_PATH="$SCRIPT_DIR/fastlane/Fastfile"

echo -e "${BLUE}=== Xcode Simulator Updater ===${NC}"
echo ""

# Check if Fastfile exists
if [ ! -f "$FASTFILE_PATH" ]; then
    echo -e "${YELLOW}Error: Fastfile not found at $FASTFILE_PATH${NC}"
    exit 1
fi

echo -e "${BLUE}Searching for App Store screenshot simulators...${NC}"

# Get list of available simulators and filter for AS naming pattern
# Using awk to parse the output and extract name and UUID
SIMULATORS=$(xcrun simctl list devices available | \
    grep -E '[1-6]_AS_' | \
    awk -F'[()]' '{
        name = $1
        uuid = $2
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", name)
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", uuid)
        if (name ~ /^[1-6]_AS_/ && uuid ~ /^[0-9A-F-]+$/) {
            # Extract the number prefix for sorting
            prefix = substr(name, 1, 1)
            printf "%s|%s|%s\n", prefix, name, uuid
        }
    }' | sort -t'|' -k1,1n)

if [ -z "$SIMULATORS" ]; then
    echo -e "${YELLOW}No simulators found matching pattern [1-6]_AS*${NC}"
    echo "Please ensure you have simulators with names starting with 1_AS, 2_AS, 3_AS, 4_AS, 5_AS, or 6_AS"
    exit 1
fi

echo -e "${GREEN}Found the following simulators:${NC}"
echo "$SIMULATORS" | while IFS='|' read -r prefix name uuid; do
    echo "  - $name ($uuid)"
done
echo ""

# Build the simulators array for the Fastfile
echo -e "${BLUE}Generating Fastfile simulator array...${NC}"

# Add each simulator to the array
echo "$SIMULATORS" | while IFS='|' read -r prefix name uuid; do
    echo "    { name: \"$name\", id: \"$uuid\"},"
done > /tmp/simulator_entries.tmp

# Create a temporary file with the updated content
# We'll replace everything between "simulators = [" and the closing "]"
awk '
BEGIN { in_simulators = 0 }
{
    if ($0 ~ /simulators = \[/) {
        in_simulators = 1
        print "    simulators = ["
        next
    }
    if (in_simulators && $0 ~ /^[[:space:]]*\]/) {
        # Print the new simulator entries from the temp file
        system("cat /tmp/simulator_entries.tmp")
        print "   ]"
        in_simulators = 0
        next
    }
    if (!in_simulators) {
        print $0
    }
}
' "$FASTFILE_PATH" > "${FASTFILE_PATH}.tmp"

# Replace the original file
mv "${FASTFILE_PATH}.tmp" "$FASTFILE_PATH"

echo -e "${GREEN}✓ Successfully updated $FASTFILE_PATH${NC}"
echo ""
echo -e "${BLUE}Updated simulators array:${NC}"
cat /tmp/simulator_entries.tmp
echo "   ]"
echo ""

# Clean up temp file
rm -f /tmp/simulator_entries.tmp

echo -e "${GREEN}Done! You can now run: fastlane screenshots${NC}"
