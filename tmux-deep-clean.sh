#!/bin/bash

# 1. Kill the running server (Forcefully)
# echo "1. Killing Tmux Server..."
tmux kill-server 2>/dev/null

# 2. Wipe the standard save folder
# echo "2. Scrubbing ~/.tmux/resurrect..."
rm -rf ~/.tmux/resurrect/*

# 3. Wipe the 'Sneaky' XDG save folder (Likely the culprit!)
# echo "3. Scrubbing ~/.local/share/tmux/resurrect..."
rm -rf ~/.local/share/tmux/resurrect/*

# 4. Wipe the Continuum saved interval (resets the timer)
rm -f ~/.tmux/plugins/tmux-continuum/scripts/continuum_save.sh

# echo "---------------------------------------------"
# echo "Deep clean complete!"
# echo "---------------------------------------------"
# echo "Please type 'tmux' now."
# echo "It should open with a single, empty session (0)."
