#!/usr/bin/env bash
payload=$(cat)

model=$(echo "$payload" | jq -r '.model.id // "?"')
tin=$(echo "$payload" | jq -r '.context_window.total_input_tokens // "?"')
tout=$(echo "$payload" | jq -r '.context_window.current_usage.output_tokens // .context_window.total_output_tokens // "?"')
ctxtotal=$(echo "$payload" | jq -r '.context_window.context_window_size // "?"')
ctxprc=$(echo "$payload" | jq -r '.context_window.used_percentage // 0' | cut -d. -f1)
workdir=$(echo "$payload" | jq -r '.workspace.current_dir // .cwd // "?"')
session=$(echo "$payload" | jq -r '.session_name // "session"')
user=$(id -nu)

printf '%s' "$payload" | jq . >~/.cursor/statusline-last.json 2>/dev/null || true

printf '> %s serving you in "%s", %s <3\n' "$model" "$session" "$user"
printf '> wd: %s | t-i/o: %s/%s | context: %s%% of %s\n' "$workdir" "$tin" "$tout" "$ctxprc" "$ctxtotal"
