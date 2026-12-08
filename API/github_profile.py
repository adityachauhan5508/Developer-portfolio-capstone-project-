"""
GitHub Profile API Integration (Q3 / CO3)
Author: Aditya Chauhan (Roll No: 2601060109)
Course: BCA Semester 1 (2026-2027) - K.R. Mangalam University

Fetches public GitHub user profile data via the GitHub REST API,
displays key summary fields, and saves the JSON response to disk.
"""

from __future__ import annotations

import json
import sys
from pathlib import Path
from typing import Any

import requests

GITHUB_USERNAME = "adityachauhan5508"
API_URL = f"https://api.github.com/users/{GITHUB_USERNAME}"
OUTPUT_FILE = Path(__file__).resolve().parent / "github_profile.json"


def fetch_github_profile(url: str = API_URL, timeout: int = 15) -> dict[str, Any]:
    """Send an HTTP GET request to the GitHub Users REST API and return parsed JSON."""
    headers = {
        "Accept": "application/vnd.github+json",
        "User-Agent": "DeveloperPortfolio-AdityaChauhan/1.0",
    }
    response = requests.get(url, headers=headers, timeout=timeout)

    if response.status_code == 404:
        raise ValueError(f"GitHub user profile not found (HTTP 404): {url}")
    if response.status_code == 403:
        raise RuntimeError(
            "GitHub API rate limit exceeded or access forbidden (HTTP 403)."
        )
    response.raise_for_status()

    data = response.json()
    if not isinstance(data, dict):
        raise ValueError("Unexpected JSON format: expected an object.")
    return data


def save_profile_json(data: dict[str, Any], output_path: Path = OUTPUT_FILE) -> None:
    """Save the fetched GitHub API response dictionary as formatted JSON."""
    output_path.parent.mkdir(parents=True, exist_ok=True)
    with output_path.open("w", encoding="utf-8") as fh:
        json.dump(data, fh, indent=2, ensure_ascii=False)
        fh.write("\n")


def display_profile(data: dict[str, Any]) -> None:
    """Print selected public GitHub profile fields in a readable format."""
    print("=" * 60)
    print("           GITHUB PROFILE SUMMARY (REST API)              ")
    print("=" * 60)
    print(f"Username            : {data.get('login') or 'Not set'}")
    print(f"Name                : {data.get('name') or 'Not set'}")
    print(f"Bio                 : {data.get('bio') or 'Not set'}")
    print(f"Public Repositories : {data.get('public_repos', 0)}")
    print(f"Followers           : {data.get('followers', 0)}")
    print(f"Following           : {data.get('following', 0)}")
    print(f"Profile URL         : {data.get('html_url') or 'Not available'}")
    print("=" * 60)


def main() -> int:
    """Run the GitHub profile fetch, display, and JSON export workflow."""
    try:
        profile = fetch_github_profile()
        display_profile(profile)
        save_profile_json(profile)
        print(f"Saved API response to: {OUTPUT_FILE}")
        return 0
    except requests.exceptions.ConnectionError as exc:
        print(f"Connection error: Could not reach GitHub API ({exc}).", file=sys.stderr)
        return 1
    except requests.exceptions.Timeout:
        print("Timeout error: GitHub API request timed out.", file=sys.stderr)
        return 1
    except requests.exceptions.HTTPError as exc:
        print(f"HTTP error: {exc}", file=sys.stderr)
        return 1
    except (ValueError, RuntimeError, json.JSONDecodeError) as exc:
        print(f"API/Data error: {exc}", file=sys.stderr)
        return 1
    except OSError as exc:
        print(f"File error while saving JSON: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
