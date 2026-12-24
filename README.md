# System utility scripts

This repository contains two standalone Bash utilities. They use standard system
commands and do not require additional dependencies.

## Backup

Create a compressed archive of a directory:

```bash
./scripts/backup.sh /path/to/source [/path/to/backup-directory]
```

If no backup directory is supplied, archives are written to `./backups` in the
current working directory. The source directory must exist, and the backup
directory cannot be inside it. Archives are named with the source directory and
creation timestamp.

## System report

Print a system report to the terminal:

```bash
./scripts/sysreport.sh
```

Save the report to a file instead:

```bash
./scripts/sysreport.sh /path/to/report.txt
```

The report includes basic operating-system, uptime, memory, filesystem, and
network-interface information. Sections requiring unavailable system commands
are marked accordingly.
