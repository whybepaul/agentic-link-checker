#!/bin/bash
# Archives the temp work directory and then cleans it for the next run.

TASK_ID=$1 # The task ID (e.g., "task_5") is passed as an argument
if [ -z "$TASK_ID" ]; then
  TASK_ID="unknown_task_$(date +%s)"
fi

# Get the absolute path of the project's root directory
PROJECT_ROOT=$(git rev-parse --show-toplevel)

# Define key paths
TEMP_DIR="$PROJECT_ROOT/.temp_work"
ARCHIVE_DIR="$PROJECT_ROOT/output/archives"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
DEST_DIR="$ARCHIVE_DIR/${TASK_ID}_${TIMESTAMP}"

# 1. Archive the data
# Check if dir exists and has files *other* than .gitkeep
if [ -d "$TEMP_DIR" ] && [ "$(ls -A $TEMP_DIR)" != ".gitkeep" ]; then
  echo "Archiving $TEMP_DIR to $DEST_DIR..."
  mkdir -p "$DEST_DIR"
  # Move all files (including hidden ones) from temp to the archive
  mv "$TEMP_DIR"/* "$DEST_DIR"/
  echo "Archival complete."
else
  echo "No temporary files to archive."
fi

# 2. Clean the temp directory for the next run
# Ensure the .gitkeep file is still there
touch "$TEMP_DIR/.gitkeep"
echo "Sandbox is clean and ready for the next task."
