# REST API Interaction Summary (Q3 / CO3)

**Author:** Aditya Chauhan (`2601060109`)  
**Script:** [`github_profile.py`](./github_profile.py)  
**Saved Response:** [`github_profile.json`](./github_profile.json)

---

## 1. What Is a REST API?

A **REST API** (Representational State Transfer Application Programming Interface) allows two software applications to communicate over HTTP using standard methods such as `GET`, `POST`, `PUT`, and `DELETE`. Clients send requests to resource URLs and receive structured payloads—most commonly in **JSON** format.

---

## 2. Endpoint & Request Details

| Property | Value |
| :--- | :--- |
| **HTTP Method** | `GET` |
| **Endpoint** | `https://api.github.com/users/adityachauhan5508` |
| **Authentication** | None required (public GitHub user endpoint) |
| **Request Headers** | `Accept: application/vnd.github+json`, `User-Agent: DeveloperPortfolio-AdityaChauhan/1.0` |
| **Observed Status Code** | `200 OK` |

---

## 3. Observed Response Fields

From the live response saved in `github_profile.json`:

| Field | Type | Observed Value | Description |
| :--- | :--- | :--- | :--- |
| `login` | `string` | `"adityachauhan5508"` | GitHub username |
| `id` | `integer` | `320433857` | Unique numeric GitHub user ID |
| `name` | `string \| null` | `null` | Public display name (not set on profile) |
| `bio` | `string \| null` | `null` | Profile biography (not set on profile) |
| `public_repos` | `integer` | `14` | Count of public repositories |
| `followers` | `integer` | `0` | Number of followers |
| `following` | `integer` | `0` | Number of accounts followed |
| `html_url` | `string` | `"https://github.com/adityachauhan5508"` | Public GitHub profile URL |
| `created_at` | `string` | `"2026-08-24T05:56:50Z"` | Account creation timestamp (UTC) |
| `updated_at` | `string` | `"2026-11-18T14:11:31Z"` | Last profile update timestamp (UTC) |

---

## 4. Example Usage

```bash
pip install -r requirements.txt
python API/github_profile.py
```

### Terminal Output

```text
============================================================
           GITHUB PROFILE SUMMARY (REST API)              
============================================================
Username            : adityachauhan5508
Name                : Not set
Bio                 : Not set
Public Repositories : 14
Followers           : 0
Following           : 0
Profile URL         : https://github.com/adityachauhan5508
============================================================
Saved API response to: C:\Users\Dell\Desktop\cs ka capstone\DeveloperPortfolio\API\github_profile.json
```

---

## 5. Error Handling Summary

- **HTTP `404`:** Raises a clear `ValueError` indicating the username/endpoint was not found.
- **HTTP `403`:** Raises a `RuntimeError` when GitHub API rate limits are exceeded.
- **Network / DNS Errors:** Caught via `requests.exceptions.ConnectionError` and `requests.exceptions.Timeout` with friendly error messages on `stderr`.
- **JSON / File Errors:** Caught via `json.JSONDecodeError` and `OSError`.
