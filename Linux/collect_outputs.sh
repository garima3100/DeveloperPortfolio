#!/bin/bash
# Q1 / CO1 - Collect system profile and Linux command outputs.
# Run this on your own Linux machine / WSL / VM, then commit the generated file.
OUT="$(dirname "$0")/command_outputs.txt"
run() { echo -e "\n===== \$ $* =====" >> "$OUT"; eval "$@" >> "$OUT" 2>&1; }
echo "Linux command outputs - generated $(date)" > "$OUT"
run whoami
run hostname
run uname -a
run cat /etc/os-release
run uptime
run date
run pwd
run ls -la
run df -h
run free -h
run lscpu
run "ps aux --sort=-%mem | head -n 10"
run ip addr
run 'echo $SHELL'
run "mkdir -p /tmp/lab_demo && touch /tmp/lab_demo/a.txt && ls -l /tmp/lab_demo"
run "chmod 755 /tmp/lab_demo/a.txt && ls -l /tmp/lab_demo/a.txt"
run "grep -c bash /etc/passwd"
echo "Saved to $OUT"
