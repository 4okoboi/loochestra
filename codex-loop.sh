#!/bin/zsh

git checkout main > /dev/null
git pull > /dev/null

to_do_task_id=$(
  gh issue list \
    --label "AFK" \
    --label "agent" \
    --search "sort:created-asc" \
    --json number \
    --jq '.[0].number'
)

echo "task id: $to_do_task_id"

task=$(gh issue view $to_do_task_id)

git checkout -b "issue/$to_do_task_id"
