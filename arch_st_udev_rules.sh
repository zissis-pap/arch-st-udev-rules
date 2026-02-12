#!/bin/bash

# Script to replace 'plugdev' with 'uucp' in udev rules files
# Must be run as root or with sudo

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if running as root
if [[ $EUID -ne 0 ]]; then
   echo -e "${RED}Error: This script must be run as root or with sudo${NC}"
   echo "Usage: sudo $0"
   exit 1
fi

# Define the directory where udev rules are stored
UDEV_DIR="/etc/udev/rules.d"

# Array of files to modify
FILES=(
    "49-stlinkv1.rules"
    "49-stlinkv2.rules"
    "49-stlinkv2-1.rules"
    "49-stlinkv3.rules"
    "99-jlink.rules"
)

echo "========================================="
echo "Replacing 'plugdev' with 'uucp' in udev rules"
echo "========================================="
echo

# Create backup directory with timestamp
BACKUP_DIR="/root/udev_rules_backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"
echo -e "${YELLOW}Backup directory created: $BACKUP_DIR${NC}"
echo

# Counter for tracking changes
modified_count=0
not_found_count=0
error_count=0

# Process each file
for file in "${FILES[@]}"; do
    filepath="$UDEV_DIR/$file"

    echo "Processing: $file"

    # Check if file exists
    if [[ ! -f "$filepath" ]]; then
        echo -e "  ${YELLOW}Warning: File not found - skipping${NC}"
        ((not_found_count++))
        echo
        continue
    fi

    # Create backup
    cp "$filepath" "$BACKUP_DIR/$file"
    echo "  Backed up to: $BACKUP_DIR/$file"

    # Check if file contains 'plugdev'
    if grep -q "plugdev" "$filepath"; then
        # Replace plugdev with uucp
        sed -i 's/plugdev/uucp/g' "$filepath"

        # Verify the replacement
        if grep -q "plugdev" "$filepath"; then
            echo -e "  ${RED}Error: Failed to replace all occurrences${NC}"
            ((error_count++))
        else
            echo -e "  ${GREEN}Successfully replaced 'plugdev' with 'uucp'${NC}"
            ((modified_count++))
        fi
    else
        echo "  No 'plugdev' entries found in this file"
    fi

    echo
done

# Summary
echo "========================================="
echo "Summary:"
echo "========================================="
echo -e "Files modified:    ${GREEN}$modified_count${NC}"
echo -e "Files not found:   ${YELLOW}$not_found_count${NC}"
echo -e "Errors:            ${RED}$error_count${NC}"
echo
echo "Backup location: $BACKUP_DIR"
echo

# Reload udev rules if any files were modified
if [[ $modified_count -gt 0 ]]; then
    echo "Reloading udev rules..."
    udevadm control --reload-rules
    udevadm trigger
    echo -e "${GREEN}udev rules reloaded successfully${NC}"
    echo
    echo "Note: You may need to unplug and replug your devices for the changes to take effect."
else
    echo "No files were modified. udev rules reload not necessary."
fi

echo
echo "Done!"
