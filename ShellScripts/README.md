# Shell Scripts Documentation (Q2 / CO2)

**Author:** Aditya Chauhan (`2601060109`)  
**Environment:** Bash on Ubuntu 26.04.1 LTS (WSL2 on Windows 11)

## Scripts Included

1. **`sysinfo.sh`** — Displays current username, hostname, operating system, kernel information, current date and time, disk usage, memory usage, current working directory, and logged-in user information.
2. **`backup.sh`** — Accepts a source directory, creates a backup directory if missing, copies the source directory with a timestamped name, and reports clear success or error messages.

---

## Setup & Execution (WSL2 Ubuntu / Linux)

1. Open **Ubuntu (WSL2)** or any Linux terminal and navigate to `ShellScripts/`:
   ```bash
   cd "/mnt/c/Users/Dell/Desktop/cs ka capstone/DeveloperPortfolio/ShellScripts"
   ```
2. Make both scripts executable:
   ```bash
   chmod +x sysinfo.sh backup.sh
   ```
   *(Note: If scripts were created on Windows, ensure LF line endings with `sed -i 's/\r$//' *.sh` if needed.)*

---

## Examples

### Run `sysinfo.sh`
```bash
./sysinfo.sh
```
Optionally save output to a file:
```bash
./sysinfo.sh > sysinfo_output.txt
```

### Run `backup.sh`
Basic usage (saves into `./backups/<folder>_backup_<YYYYMMDD_HHMMSS>`):
```bash
./backup.sh ../Linux
```
Custom destination folder:
```bash
./backup.sh ../Linux /tmp/my_backups
```
Error handling example (missing source directory):
```bash
./backup.sh ./non_existent_folder
# Error: Source path './non_existent_folder' does not exist.
```
