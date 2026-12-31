#!/bin/bash

WORKSPACE_NUM=$(swaymsg -r -t get_workspaces | jq '.[] | select(.focused) | .num') # gets focused workspace num

swaymsg -r -t get_tree | jq -r --arg OUTPUT "$(swaymsg -t get_outputs -r | jq -r '.[] | select(.focused) | .name')" --argjson WORKSPACE "$WORKSPACE_NUM" '.nodes[] | select(.name == $OUTPUT) | .nodes[] | select(.num == $WORKSPACE) | .. | objects | select(.nodes == []) | .id' | # this part (before piping to the while loop) see (1)
while read -r id; do
  # id value is piped from (1) as a stream, move each one to its own workspace
  swaymsg "[con_id=$id] move container to workspace number $WORKSPACE_NUM"
  ((WORKSPACE_NUM++))
done

# (1) it selects the focused output and workspace, walks down into all items, and selects only objects where its `nodes` is an empty array (.nodes == []). These are each app's window (or "con"). It selects each of the app's id and gets piped to "while read". Hence, the command outputs a stream of ids, each one reading in order by the while read
