# Author: Prashant Janghu (Roll No: 2601420024)
# Description: Fetches a GitHub profile via the REST API and prints four fields
import json
import urllib.request

URL = "https://api.github.com/users/prashantjanghu-dev"

with urllib.request.urlopen(URL) as response:
    print("HTTP status:", response.status)
    data = json.load(response)

print("Name:     ", data["name"])
print("Repos:    ", data["public_repos"])
print("Followers:", data["followers"])
print("Joined:   ", data["created_at"])
