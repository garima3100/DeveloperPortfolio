# System Profile (Q1 - CO1)

Fill in the values from `command_outputs.txt` after running `collect_outputs.sh`.

| Item | Value |
|------|-------|
| OS / Distribution | (from `Ubuntu24.04.5 LTS`) |
| Kernel | (from `6.6.159+ (x86_64), #1 SMP Thu Oct 22 03:07:54 UTC 2026`) |
| Hostname | (from `a08aa5885a17`) |
| CPU | (from `Intel Xeon @ 2.20GHz (2 CPUs)`) |
| RAM | (from `12 GiB`) |
| Disk | (from `108G (/)`) |
| Shell | (from `/bin/bash`) |

## Commands used and what they do
| Command | Purpose |
|---------|---------|
| `whoami` | Current user |
| `uname -a` | Kernel and system info |
| `cat /etc/os-release` | Distribution details |
| `ls -la` | List files with permissions, including hidden |
| `df -h` | Disk usage, human readable |
| `free -h` | Memory usage |
| `ps aux` | Running processes |
| `chmod` | Change file permissions |
| `grep` | Search text patterns |
| `ip addr` | Network interfaces |

## Documentation
Use `man <command>` or `<command> --help` to read built-in documentation, e.g. `man grep`.
