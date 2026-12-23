# tmux: `t` plus the two dev layouts you use (tdl / tds, from Omarchy).

alias t='tmux ls'

# Dev layout: editor (big, left) + terminal strip (bottom) + 1–2 AI panes (right).
tdl() {
  [[ -z $1 ]] && { echo 'Usage: tdl <ai_command> [<second_ai>]'; return 1; }
  [[ -z $TMUX ]] && { echo "Must be inside tmux."; return 1; }
  local current_dir="$PWD" ai="$1" ai2="$2"
  local editor_pane="$TMUX_PANE" ai_pane ai2_pane
  tmux rename-window -t "$editor_pane" "$(basename "$current_dir")"
  tmux split-window -v -p 15 -t "$editor_pane" -c "$current_dir"
  ai_pane=$(tmux split-window -h -p 30 -t "$editor_pane" -c "$current_dir" -P -F '#{pane_id}')
  if [[ -n $ai2 ]]; then
    ai2_pane=$(tmux split-window -v -t "$ai_pane" -c "$current_dir" -P -F '#{pane_id}')
    tmux send-keys -t "$ai2_pane" "$ai2" C-m
  fi
  tmux send-keys -t "$ai_pane" "$ai" C-m
  tmux send-keys -t "$editor_pane" "$EDITOR ." C-m
  tmux select-pane -t "$editor_pane"
}

# Dev square: editor + diff watch on top, terminal + opencode below (Omarchy).
# NOTE: the diff pane runs `hunk`, which is not installed.
tds() {
  [[ -n $1 ]] && { echo 'Usage: tds'; return 1; }
  [[ -z $TMUX ]] && { echo "Must be inside tmux."; return 1; }
  local current_dir="$PWD"
  local editor_pane="$TMUX_PANE" diff_pane terminal_pane opencode_pane
  tmux rename-window -t "$editor_pane" "$(basename "$current_dir")"
  terminal_pane=$(tmux split-window -v -p 50 -t "$editor_pane" -c "$current_dir" -P -F '#{pane_id}')
  diff_pane=$(tmux split-window -h -p 50 -t "$editor_pane" -c "$current_dir" -P -F '#{pane_id}')
  opencode_pane=$(tmux split-window -h -p 50 -t "$terminal_pane" -c "$current_dir" -P -F '#{pane_id}')
  tmux send-keys -t "$editor_pane" -l "$EDITOR ."
  tmux send-keys -t "$editor_pane" C-m
  tmux send-keys -t "$diff_pane" -l "hunk diff --watch"
  tmux send-keys -t "$diff_pane" C-m
  tmux send-keys -t "$opencode_pane" -l "opencode"
  tmux send-keys -t "$opencode_pane" C-m
  tmux select-pane -t "$editor_pane"
}
