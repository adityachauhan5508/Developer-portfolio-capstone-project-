# GitHub REST API Integration (Q3 / CO3)

**Author:** Aditya Chauhan (`2601060109`)  
**Endpoint:** `https://api.github.com/users/adityachauhan5508`

## Overview

`github_profile.py` sends an HTTP `GET` request to the public GitHub Users REST API using Python's `requests` library, parses the JSON payload, prints key profile fields, and saves the full response to `github_profile.json`.

---

## Setup & Execution

1. Install dependencies from the repository root:
   ```bash
   pip install -r requirements.txt
   ```
2. Run the script:
   ```bash
   python API/github_profile.py
   ```

---

## API Details

- **HTTP Method:** `GET`
- **URL:** `https://api.github.com/users/adityachauhan5508`
- **Headers:**
  - `Accept: application/vnd.github+json`
  - `User-Agent: DeveloperPortfolio-AdityaChauhan/1.0`
- **Key Response Fields:**
  - `login` — GitHub username
  - `name` — Display name
  - `bio` — Profile biography
  - `public_repos` — Number of public repositories
  - `followers` — Follower count
  - `following` — Following count
  - `html_url` — Public GitHub profile URL

---

## Error Handling

`github_profile.py` handles:
- `404 Not Found` (invalid or missing GitHub username)
- `403 Forbidden` (GitHub API rate limit exceeded)
- Other HTTP status errors via `response.raise_for_status()`
- Network/DNS failures (`requests.exceptions.ConnectionError`)
- Request timeouts (`requests.exceptions.Timeout`)
- JSON decoding and file write errors (`json.JSONDecodeError`, `OSError`)
