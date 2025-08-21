#!/usr/bin/env bash
progress_bar() {
  local length=50
  local current=$1
  local total=$2
  local bar_char='▓'
  local empty_char='░'
  local percent=$((current * 100 / total))
  local bars=$((percent * length / 100))
  local bar=''
  for ((i = 0; i < bars; i++)); do bar+="$bar_char"; done
  for ((i = bars; i < length; i++)); do bar+="$empty_char"; done
  echo -ne "$bar"
}
progress_bar "1" "10"
