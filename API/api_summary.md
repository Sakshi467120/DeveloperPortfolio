# API Interaction Summary

## REST API
A REST API allows different applications to communicate over the internet using HTTP methods. It sends and receives data in formats such as JSON.

## HTTP Status Codes
- **200 OK:** The request was successful.
- **404 Not Found:** The requested resource was not found.

## GitHub API
The GitHub API provides information about GitHub users and repositories.

Command:
`curl https://api.github.com/users/Sakshi467120`

## JSONPlaceholder API
JSONPlaceholder is a free fake REST API used for testing.

Command:
`curl https://jsonplaceholder.typicode.com/posts`

## jq Explanation
The command:

`cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `cat`: Reads the JSON file.
- `|`: Sends output to the next command.
- `jq`: Filters JSON data.
- `.name`: Displays the user's name.
- `.public_repos`: Displays public repositories.
- `.followers`: Displays followers.
- `.created_at`: Displays account creation date.
- `jq length`: Counts the number of posts in the JSON array.
