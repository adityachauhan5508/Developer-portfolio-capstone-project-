# Linux Command-Line Documentation (Q1 / CO1)

**Author:** Aditya Chauhan | **Roll No:** `2601060109` | **Course:** BCA Semester 1 (2026–2027)  
**Institution:** K.R. Mangalam University, Gurugram  
**Environment:** Windows 11 with **Ubuntu 26.04.1 LTS (WSL2)**

---

## Running Linux on Windows 11 (WSL2 Ubuntu Setup Guide)

If you are on Windows 11 and want to run genuine Linux commands locally:

1. Open **PowerShell** as Administrator and install WSL with Ubuntu:
   ```powershell
   wsl --install -d Ubuntu
   ```
2. Restart your computer if prompted, then launch **Ubuntu** from the Start Menu and create a Linux username and password.
3. Verify the installation from PowerShell or Windows Terminal:
   ```powershell
   wsl -l -v
   ```
4. Navigate to your project folder inside WSL (Windows `C:\` is mounted at `/mnt/c`):
   ```bash
   cd "/mnt/c/Users/Dell/Desktop/cs ka capstone/DeveloperPortfolio"
   ```

---

## Essential Linux Commands Reference

### 1. `pwd`
- **Purpose:** Prints the full path of the current working directory.
- **Syntax:** `pwd [OPTION]`
- **Example:** `pwd`
- **Expected Output / Explanation:** Displays your current location in the filesystem, e.g. `/home/Aditya`.

### 2. `ls`
- **Purpose:** Lists files and directories in the current or specified directory.
- **Syntax:** `ls [OPTION]... [FILE]...`
- **Example:** `ls`
- **Expected Output / Explanation:** Prints visible filenames and folder names in columns (e.g. `Linux  ShellScripts  API  Portfolio`).

### 3. `ls -la`
- **Purpose:** Lists all files including hidden files (starting with `.`) in long format with permissions, owner, size, and modification time.
- **Syntax:** `ls -la [DIRECTORY]`
- **Example:** `ls -la ~`
- **Expected Output / Explanation:** Shows `.`, `..`, `.bashrc`, `.profile`, and regular files with columns like `-rw-r--r-- 1 Aditya Aditya 3771 ...`.

### 4. `cd`
- **Purpose:** Changes the current working directory.
- **Syntax:** `cd [DIRECTORY]`
- **Example:** `cd ~/projects` or `cd ..`
- **Expected Output / Explanation:** Produces no output on success; updates your shell's active directory (`cd ..` moves up one level, `cd ~` returns home).

### 5. `mkdir`
- **Purpose:** Creates one or more new directories.
- **Syntax:** `mkdir [OPTION]... DIRECTORY...`
- **Example:** `mkdir -p lab_practice/week1`
- **Expected Output / Explanation:** Creates `lab_practice` and nested `week1` (`-p` creates parent directories if they do not exist and avoids errors if already present).

### 6. `touch`
- **Purpose:** Creates an empty file if it does not exist, or updates its last-modified timestamp.
- **Syntax:** `touch [OPTION]... FILE...`
- **Example:** `touch notes.txt`
- **Expected Output / Explanation:** Creates a `0`-byte file named `notes.txt` in the current directory.

### 7. `cat`
- **Purpose:** Concatenates and displays the contents of a file in the terminal.
- **Syntax:** `cat [OPTION]... [FILE]...`
- **Example:** `cat /etc/os-release`
- **Expected Output / Explanation:** Prints the entire file content to standard output (e.g., OS name and version details).

### 8. `echo`
- **Purpose:** Prints a line of text or variable value to standard output.
- **Syntax:** `echo [OPTION]... [STRING]...`
- **Example:** `echo "Hello, $USER!"`
- **Expected Output / Explanation:** Outputs `Hello, Aditya!` (expands environment variables inside double quotes).

### 9. `cp`
- **Purpose:** Copies files or directories from a source to a destination.
- **Syntax:** `cp [OPTION]... SOURCE DEST`
- **Example:** `cp -r source_dir backup_dir`
- **Expected Output / Explanation:** Copies `source_dir` and all its contents recursively (`-r`) into `backup_dir`.

### 10. `mv`
- **Purpose:** Moves or renames files and directories.
- **Syntax:** `mv [OPTION]... SOURCE DEST`
- **Example:** `mv draft.txt final.txt`
- **Expected Output / Explanation:** Renames `draft.txt` to `final.txt` (or moves it if `DEST` is an existing directory).

### 11. `rm`
- **Purpose:** Removes (deletes) files or directories.
- **Syntax:** `rm [OPTION]... FILE...`
- **Example:** `rm temp.txt` or `rm -r old_folder`
- **Expected Output / Explanation:** Permanently deletes `temp.txt` (use `-i` for confirmation prompt, `-r` for directories; be cautious as Linux CLI has no Recycle Bin).

### 12. `grep`
- **Purpose:** Searches for lines matching a text pattern inside files or piped output.
- **Syntax:** `grep [OPTION]... PATTERN [FILE]...`
- **Example:** `grep -i "ubuntu" /etc/os-release`
- **Expected Output / Explanation:** Prints all lines containing `ubuntu` (case-insensitive with `-i`), such as `PRETTY_NAME="Ubuntu 26.04.1 LTS"`.

### 13. `find`
- **Purpose:** Searches for files and directories in a directory hierarchy by name, type, size, or time.
- **Syntax:** `find [PATH] [EXPRESSION]`
- **Example:** `find . -name "*.sh"`
- **Expected Output / Explanation:** Recursively lists all `.sh` script files under the current directory (e.g., `./ShellScripts/sysinfo.sh`).

### 14. `whoami`
- **Purpose:** Prints the effective username of the current user.
- **Syntax:** `whoami`
- **Example:** `whoami`
- **Expected Output / Explanation:** Outputs the active Linux user account name, e.g., `Aditya`.

### 15. `hostname`
- **Purpose:** Displays or sets the system's network hostname.
- **Syntax:** `hostname [OPTION]`
- **Example:** `hostname`
- **Expected Output / Explanation:** Outputs the machine name, e.g., `DESKTOP-ID841KE`.

### 16. `uname`
- **Purpose:** Prints system and kernel information.
- **Syntax:** `uname [OPTION]...`
- **Example:** `uname -a`
- **Expected Output / Explanation:** Displays kernel name, hostname, kernel release, version, machine architecture, and OS (e.g., `Linux DESKTOP-ID841KE 6.18.58.1-microsoft-standard-WSL2 ... x86_64 GNU/Linux`).

### 17. `date`
- **Purpose:** Displays the current system date and time.
- **Syntax:** `date [OPTION]... [+FORMAT]`
- **Example:** `date "+%Y-%m-%d %H:%M:%S"`
- **Expected Output / Explanation:** Prints formatted date/time such as `2026-12-08 21:05:00` (useful for timestamps in backup scripts).

### 18. `df -h`
- **Purpose:** Reports filesystem disk space usage in human-readable units (`K`, `M`, `G`).
- **Syntax:** `df -h [FILE]...`
- **Example:** `df -h`
- **Expected Output / Explanation:** Displays columns `Filesystem`, `Size`, `Used`, `Avail`, `Use%`, and `Mounted on` (showing `/`, `/mnt/c`, etc.).

### 19. `free -h`
- **Purpose:** Displays total, used, free, and available RAM and swap memory in human-readable format.
- **Syntax:** `free -h`
- **Example:** `free -h`
- **Expected Output / Explanation:** Shows `Mem:` (`7.6Gi` total, `7.1Gi` available) and `Swap:` (`2.0Gi` total).

### 20. `ps`
- **Purpose:** Displays a snapshot of currently running processes.
- **Syntax:** `ps [OPTIONS]`
- **Example:** `ps aux | head -n 10`
- **Expected Output / Explanation:** Lists running processes with `USER`, `PID`, `%CPU`, `%MEM`, and `COMMAND`.

### 21. `top`
- **Purpose:** Provides a real-time, interactive view of running processes, CPU load, and memory usage.
- **Syntax:** `top [OPTIONS]`
- **Example:** `top -b -n 1 | head -n 15`
- **Expected Output / Explanation:** Shows system uptime, task counts, `%Cpu(s)`, memory summary, and top CPU-consuming processes (`-b -n 1` runs one batch snapshot without interactive mode).

### 22. `ip addr`
- **Purpose:** Displays network interfaces and their assigned IPv4/IPv6 addresses.
- **Syntax:** `ip addr [show]`
- **Example:** `ip addr`
- **Expected Output / Explanation:** Lists interfaces like `lo` (`127.0.0.1/8`) and `eth0` (e.g., `172.20.23.138/20`) along with MAC and link states.
