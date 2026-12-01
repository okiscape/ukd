#!/usr/bin/env bash
payload=$(cat)
model=$(echo "$payload" | jq -r '.model.id')

printf '%s' "$payload" | jq . > ~/.cursor/statusline-last.json

tin=$(echo "$payload" | jq -r ".context_window.total_input_tokens")
tout=$(echo "$payload" | jq -r ".context_window.current_usage.output_tokens")
ctxuse=$(echo "$payload" | jq -r ".context_window.current_usage")
ctxtotal=$(echo "$payload" | jq -r ".context_window.context_window_size")
ctxprc=$(echo "$payload" | jq -r '.context_window.used_percentage // 0' | cut -d. -f1)

workdir=$(echo "$payload" | jq -r ".workspace.current_dir")
session=$(echo "$payload" | jq -r ".session_name")


echo "> $model serving you in \"$session\", $(id -nu) <3
> wd: $workdir | t-i/o: $tin/$tout | context: $ctxprc% of $ctxtotal"