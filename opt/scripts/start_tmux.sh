SESSION="auto_start_session"
tmux new-session -d -s $SESSION -n "Window1" "/opt/scripts/script1.sh"
tmux new-window -t $SESSION:1 -n "Window2" "/opt/scripts/script2.sh"
tmux select-window -t $SESSION:0

