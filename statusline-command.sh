#!/bin/bash

# Status line script for Claude Code
# Shows: directory, model, session name, time

input=$(cat)

# ============================================
# Extract Information from JSON Input
# ============================================
current_dir=$(echo "$input" | jq -r '.workspace.current_dir // empty')
model_name=$(echo "$input" | jq -r '.model.display_name // empty')
session_id=$(echo "$input" | jq -r '.session_id // empty')
session_name=$(echo "$input" | jq -r '.session_name // empty')

# Get current time
current_time=$(date +%H:%M)

# Convert home directory to ~ notation
# Modify the path below to match your home directory
if [ -z "$current_dir" ]; then
    current_dir="~"
else
    current_dir=$(echo "$current_dir" | sed "s|^/Users/\$USER|~|")
fi

# Determine session display: rename > full session_id
if [ -n "$session_name" ] && [ "$session_name" != "null" ]; then
    session_display="$session_name"
elif [ -n "$session_id" ] && [ "$session_id" != "null" ]; then
    session_display="$session_id"
else
    session_display="unknown"
fi

# ============================================
# Build Status Line Output
# ============================================

# Color codes (256-color ANSI)
COLOR_DIR="\033[38;5;140m"      # Purple
COLOR_MODEL="\033[38;5;117m"    # Cyan
COLOR_SESSION="\033[38;5;208m"  # Orange
COLOR_SEPARATOR="\033[38;5;240m" # Gray
COLOR_TIME="\033[38;5;240m"     # Gray
COLOR_RESET="\033[0m"

# 1. Directory path in brackets (Purple)
printf "${COLOR_DIR}[%s]${COLOR_RESET}" "$current_dir"

# 2. Model name (Cyan)
printf " ${COLOR_MODEL}%s${COLOR_RESET}" "$model_name"

# 3. Separator
printf " ${COLOR_SEPARATOR}|${COLOR_RESET}"

# 4. Session (Orange)
printf " ${COLOR_SESSION}%s${COLOR_RESET}" "$session_display"

# 5. Separator + Time
printf " ${COLOR_SEPARATOR}|${COLOR_RESET} ${COLOR_TIME}@%s${COLOR_RESET}" "$current_time"
