
#!/bin/bash

# DeveloperPortfolio Backup Script

PROJECT_DIR="$HOME/DeveloperPortfolio"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

BACKUP_FILE="$BACKUP_DIR/DeveloperPortfolio_$TIMESTAMP.tar.gz"

echo "=================================="
echo "   DEVELOPER PORTFOLIO BACKUP"
echo "=================================="

# Check project directory
if [ ! -d "$PROJECT_DIR" ]; then
    echo "Error: Project directory not found!"
    exit 1
fi

# Create backup directory
mkdir -p "$BACKUP_DIR"

echo "Creating backup..."

# Create compressed backup
if tar -czf "$BACKUP_FILE" -C "$HOME" DeveloperPortfolio; then
    echo "Backup completed successfully!"
    echo "Backup location: $BACKUP_FILE"
    echo "Backup size:"
    du -h "$BACKUP_FILE"
else
    echo "Backup failed!"
    exit 1
fi

echo "=================================="
echo "       BACKUP FINISHED"
echo "=================================="
