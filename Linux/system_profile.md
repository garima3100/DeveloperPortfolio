# System Profile (Q1 - CO1)

Fill in the values from `command_outputs.txt` after running `collect_outputs.sh`.

| Item | Value |
|------|-------|
| OS / Distribution | (from `cat /etc/os-release`) |
| Kernel | (from `uname -r`) |
| Hostname | (from `hostname`) |
| CPU | (from `lscpu`) |
| RAM | (from `free -h`) |
| Disk | (from `df -h`) |
| Shell | (from `echo $SHELL`) |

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
