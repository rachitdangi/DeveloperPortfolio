
#!/bin/bash

echo "================================"
echo "       CLEANUP SCRIPT"
echo "================================"

TEMP_DIR="$HOME/DeveloperPortfolio/temp"

if [ -d "$TEMP_DIR" ]; then
    rm -rf "$TEMP_DIR"
    echo "Temporary files deleted successfully!"
else
    echo "No temporary folder found."
fi

echo "Cleanup completed!"
