#!/bin/bash

WORKSPACE_NUM=$(swaymsg -r -t get_workspaces | jq '.[] | select(.focused) | .num')

swaymsg -r -t get_tree | jq -r --arg OUTPUT "$(swaymsg -t get_outputs -r | jq -r '.[] | select(.focused == true) | .name')" --argjson WORKSPACE "$WORKSPACE_NUM" '.nodes[] | select(.name == $OUTPUT) | .nodes[] | select(.num == $WORKSPACE) | .nodes[] | .. | objects | select(.nodes == []) | .id' |
while read -r id; do
    swaymsg "[con_id=$id] move container to workspace number $WORKSPACE_NUM"
    ((WORKSPACE_NUM++))
done
