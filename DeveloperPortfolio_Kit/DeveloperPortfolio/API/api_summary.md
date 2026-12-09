# API Summary

## What is a REST API?
A REST API lets one program ask another program for data over the internet using standard HTTP methods such as GET and POST. The server replies with data, usually in JSON format, so an app can use it without knowing how the server works inside.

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
