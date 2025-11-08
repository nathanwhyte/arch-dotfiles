#!/usr/bin/env bash

tmux copy-mode
tmux send-keys '0' 'w' 'w'
tmux send -X begin-selection
tmux send-keys '$' 'b' 'e'
tmux send -X copy-pipe-and-cancel pbcopy
