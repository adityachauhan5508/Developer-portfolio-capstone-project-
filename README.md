# BEGINNER DEVELOPER ECOSYSTEM PORTFOLIO (`DeveloperPortfolio`)

**Author:** Aditya Chauhan | **Roll No:** `2601060109`  
**Program:** Bachelor of Computer Applications (BCA) — 1st Semester (Session 2026–2027)  
**University:** K.R. Mangalam University, Gurugram, India  
**GitHub:** https://github.com/adityachauhan5508/Developer-portfolio-capstone-project-  
**LinkedIn:** https://www.linkedin.com/in/aditya-chauhan-1bb0412b4

---

## Table of Contents

- [Project Description](#project-description)
- [Student Information](#student-information)
- [Objectives & Learning Outcomes](#objectives--learning-outcomes)
- [Repository Structure](#repository-structure)
- [Q1 (CO1) — Linux Documentation & System Profiling](#q1-co1--linux-documentation--system-profiling)
- [Q2 (CO2) — Bash Shell Scripting](#q2-co2--bash-shell-scripting)
- [Q3 (CO3) — Python GitHub REST API Integration](#q3-co3--python-github-rest-api-integration)
- [Q4 (CO4) — Personal Portfolio, Resume & Roadmap](#q4-co4--personal-portfolio-resume--roadmap)
- [Technologies Used](#technologies-used)
- [Installation & Execution Instructions](#installation--execution-instructions)
- [Screenshots & Evidence](#screenshots--evidence)
- [How to Access the Portfolio Website](#how-to-access-the-portfolio-website)
- [Author Information](#author-information)

---

## Project Description

**DeveloperPortfolio** is a BCA Semester 1 capstone project demonstrating practical competence across core developer ecosystem tools: Ubuntu Linux (WSL2 on Windows 11), Bash shell automation, Python REST API integration, Git/GitHub version control, and responsive front-end web development.

---

## Student Information

| Field | Details |
| :--- | :--- |
| **Full Name** | Aditya Chauhan |
| **University** | K.R. Mangalam University |
| **Course & Semester** | Bachelor of Computer Applications (BCA) — 1st Semester |
| **Roll Number** | `2601060109` |
| **Academic Session** | 2026–2027 |
| **Email** | adityachauhan5508@gmail.com |
| **Location** | Gurugram, India |
| **Host OS** | Windows 11 (with Ubuntu 26.04.1 LTS on WSL2) |

---

## Objectives & Learning Outcomes

### Objectives
- Profile system hardware and document essential Linux CLI commands in a real Ubuntu environment.
- Automate system diagnostics and timestamped backups using Bash scripts.
- Fetch, validate, and persist live JSON data from the GitHub REST API using Python.
- Present academic credentials, a 6-stage learning roadmap, an ATS-friendly resume PDF, and a responsive personal portfolio website.

### Learning Outcomes
- **CO1:** Confidently navigate and inspect a Linux environment (`pwd`, `ls -la`, `grep`, `find`, `df -h`, `free -h`, `ps`, `top`, `ip addr`).
- **CO2:** Write modular, executable Bash scripts with conditionals, error handling, and timestamps.
- **CO3:** Consume public REST APIs in Python using `requests` with clean exception handling.
- **CO4:** Build and publish a structured developer portfolio using HTML, CSS, JavaScript, Git, and GitHub.

---

## Repository Structure

```text
DeveloperPortfolio/
├── Linux/
│   ├── system_profile.md
│   ├── commands_output.txt
│   └── linux_documentation.md
├── ShellScripts/
│   ├── sysinfo.sh
│   ├── backup.sh
│   └── README.md
├── API/
│   ├── github_profile.py
│   ├── github_profile.json
│   ├── api_summary.md
│   └── README.md
├── Portfolio/
│   ├── resume.pdf
│   ├── learning_roadmap.md
│   ├── linkedin_profile.md
│   └── README.md
├── Screenshots/
│   ├── Linux/
│   ├── ShellScripts/
│   ├── API/
│   ├── GitHub/
│   ├── LinkedIn/
│   └── README.md
├── assets/
│   ├── css/style.css
│   ├── js/main.js
│   └── images/dev-emblem.svg
├── index.html
├── README.md
├── requirements.txt
└── .gitignore
```

---

## Q1 (CO1) — Linux Documentation & System Profiling

- [`Linux/system_profile.md`](./Linux/system_profile.md) — Genuine hardware & Ubuntu 26.04.1 LTS (WSL2) profile plus binary conversion exercises.
- [`Linux/linux_documentation.md`](./Linux/linux_documentation.md) — Command reference covering all 22 core commands (`pwd`, `ls`, `ls -la`, `cd`, `mkdir`, `touch`, `cat`, `echo`, `cp`, `mv`, `rm`, `grep`, `find`, `whoami`, `hostname`, `uname`, `date`, `df -h`, `free -h`, `ps`, `top`, `ip addr`) and a Windows 11 WSL2 setup guide.
- [`Linux/commands_output.txt`](./Linux/commands_output.txt) — Real terminal output captured from Ubuntu 26.04.1 LTS (WSL2).

---

## Q2 (CO2) — Bash Shell Scripting

- [`ShellScripts/sysinfo.sh`](./ShellScripts/sysinfo.sh) — Displays username, hostname, OS, kernel, date/time, disk usage, memory usage, working directory, and logged-in user info.
- [`ShellScripts/backup.sh`](./ShellScripts/backup.sh) — Creates timestamped directory backups with missing-directory validation and auto-creation of the backup folder.
- [`ShellScripts/README.md`](./ShellScripts/README.md) — Setup, permissions, and usage examples.

---

## Q3 (CO3) — Python GitHub REST API Integration

- [`API/github_profile.py`](./API/github_profile.py) — Queries `https://api.github.com/users/adityachauhan5508` via `requests`, handles HTTP and connection errors, prints profile fields, and writes JSON output.
- [`API/github_profile.json`](./API/github_profile.json) — Live JSON response retrieved from the GitHub REST API.
- [`API/api_summary.md`](./API/api_summary.md) & [`API/README.md`](./API/README.md) — Endpoint documentation, observed fields, and error-handling details.

---

## Q4 (CO4) — Personal Portfolio, Resume & Roadmap

- [`Portfolio/resume.pdf`](./Portfolio/resume.pdf) — One-page ATS-friendly PDF resume with clickable links.
- [`Portfolio/learning_roadmap.md`](./Portfolio/learning_roadmap.md) — 6-stage career roadmap from BCA Semester 1 to technical interviews.
- [`Portfolio/linkedin_profile.md`](./Portfolio/linkedin_profile.md) — LinkedIn profile URL, headline, summary, and improvement recommendations.
- [`index.html`](./index.html) — Responsive dark-navy portfolio website.

---

## Technologies Used

- **Web:** HTML5, CSS3, JavaScript (ES6)
- **Programming & Scripting:** Python 3 (`requests`), Bash
- **Operating Systems:** Windows 11, Ubuntu 26.04.1 LTS (WSL2)
- **Version Control:** Git, GitHub

---

## Installation & Execution Instructions

### 1. Run the Bash Scripts (Ubuntu / WSL2)
```bash
cd ShellScripts
chmod +x sysinfo.sh backup.sh
./sysinfo.sh
./backup.sh ../Linux ./backups
```

### 2. Run the Python GitHub API Script
```bash
pip install -r requirements.txt
python API/github_profile.py
```

---

## Screenshots & Evidence

Personal terminal and browser screenshots are organized under [`Screenshots/`](./Screenshots/README.md):
- `Screenshots/Linux/`
- `Screenshots/ShellScripts/`
- `Screenshots/API/`
- `Screenshots/GitHub/`
- `Screenshots/LinkedIn/`

See [`Screenshots/README.md`](./Screenshots/README.md) for the evidence index. Linux, shell-script, API, Git push, and GitHub repository screenshots are included; a LinkedIn profile screenshot remains optional evidence to add if required.

---

## How to Access the Portfolio Website

- **Locally:** Open `index.html` directly in any modern browser, or serve it locally:
  ```bash
  python -m http.server 8000
  ```
  Then visit `http://localhost:8000`.
- **GitHub Pages (optional):** To publish this repository as a website, enable Pages in **Settings → Pages → Deploy from branch (`main` / root)**. GitHub Pages must be enabled separately.

---

## Author Information

**Aditya Chauhan**  
BCA 1st Semester (`2601060109`) — K.R. Mangalam University, Gurugram  
- Email: `adityachauhan5508@gmail.com`  
- GitHub: https://github.com/adityachauhan5508/Developer-portfolio-capstone-project-  
- LinkedIn: https://www.linkedin.com/in/aditya-chauhan-1bb0412b4

## Supporting screenshots

Linux terminal and documentation screenshots supplied for Q1/CO1 are organized in [`Screenshots/Linux/`](Screenshots/Linux/README.md) in command-oriented order. The overall evidence index is available in [`Screenshots/README.md`](Screenshots/README.md). Shell script, API, GitHub repository, and LinkedIn screenshots should be added to their matching folders after the corresponding activities are genuinely completed.
