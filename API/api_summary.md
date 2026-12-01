# REST API Interaction Summary

## 1. What is a REST API?

A REST (Representational State Transfer) API is an architectural style that lets client applications communicate with a server over standard HTTP methods such as `GET`, `POST`, `PUT`, and `DELETE`. Data is exposed as resources identified by URLs (for example, `/users/abhijeetmaddheshiya-debug` or `/posts`) and is typically exchanged in lightweight, structured JSON format. Because REST APIs are stateless, each request contains all the information the server needs to process it independently.

---

## 2. HTTP Status Codes Observed

- **`200 OK`:** Indicates that the HTTP request succeeded and the server returned the requested resource in the response body (for example, fetching a valid GitHub profile from `https://api.github.com/users/abhijeetmaddheshiya-debug` or posts from `https://jsonplaceholder.typicode.com/posts`).
- **`404 Not Found`:** Indicates that the server is reachable, but the requested endpoint or resource does not exist (for example, querying a misspelled URL or a nonexistent GitHub username).

---

## 3. `jq` Filter Breakdown

Command executed to extract specific fields from `API/github_profile.json`:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

How each part of the filter works:

- **`{ ... }`:** Constructs a brand-new JSON object containing only the selected key–value pairs rather than printing the full API payload.
- **`name:.name`:** Creates the output key `"name"` and sets its value to the `.name` field from the input JSON.
- **`repos:.public_repos`:** Renames the GitHub API field `.public_repos` to a shorter key `"repos"` in the output object.
- **`followers:.followers`:** Extracts the `.followers` integer count under the `"followers"` key.
- **`joined:.created_at`:** Maps the `.created_at` ISO-8601 timestamp string to a readable `"joined"` key.

---

## 4. Captured Endpoints

- **GitHub User Profile:** `https://api.github.com/users/abhijeetmaddheshiya-debug` → saved in `API/github_profile.json`
- **JSONPlaceholder Posts:** `https://jsonplaceholder.typicode.com/posts` → saved in `API/sample_posts.json` (checked item count with `jq length`)
