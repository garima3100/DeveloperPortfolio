"""Q3 / CO3 - Call a public REST API (GitHub) and save the JSON response.
Uses only the standard library. Usage: python3 fetch_api.py [github_username]
"""
import json
import sys
import urllib.request
import urllib.error

username = sys.argv[1] if len(sys.argv) > 1 else "garima3100"
url = f"https://api.github.com/users/{username}"

req = urllib.request.Request(url, headers={"User-Agent": "DeveloperPortfolio-Lab"})
try:
    with urllib.request.urlopen(req, timeout=10) as resp:
        print("HTTP status:", resp.status)
        data = json.load(resp)
except urllib.error.HTTPError as e:
    sys.exit(f"HTTP error {e.code}: {e.reason}")
except urllib.error.URLError as e:
    sys.exit(f"Network error: {e.reason}")

with open("api_response.json", "w") as f:
    json.dump(data, f, indent=2)

print("Saved api_response.json")
for key in ("login", "name", "public_repos", "followers", "created_at"):
    print(f"{key}: {data.get(key)}")
