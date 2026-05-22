#!/bin/zsh

git checkout main
git pull

tasks=$(gh issue list --label "AFK" --label "agent" --search "sort:created-asc")

echo "tasks: $tasks"

to_do_task_id=$(tasks | head -n1 | cut -f1)

task=$(gh issue view $to_do_task_id)

git checkout -b "issue/$to_to_do_task_id"
