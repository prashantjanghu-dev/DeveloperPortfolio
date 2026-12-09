# API Summary

## What is a REST API?
A REST API works like a waiter in a restaurant. I make a request (GET /users/prashantjanghu-dev), and the server brings back the data I asked for. The data comes in JSON, which is easy for programs to read.

## HTTP status codes observed
- **200 OK**: the request worked and the data came back (for example, my GitHub profile).
- **404 Not Found**: the thing I asked for does not exist (for example, a GitHub username that is not registered).

## jq filter used
```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

| Part | What it does |
|---|---|
| `jq` | Command-line tool for reading and reshaping JSON |
| `{ ... }` | Builds a new JSON object with only the fields I choose |
| `name:.name` | Creates the key `name` from the input's `name` field (the leading `.` means "from the current object") |
| `repos:.public_repos` | Creates `repos` from the number of public repositories |
| `followers:.followers` | Creates `followers` from the follower count |
| `joined:.created_at` | Creates `joined` from the account creation date |
