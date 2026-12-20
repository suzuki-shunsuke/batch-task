#!/usr/bin/env bash

set -eu

# Replace gopkg.in/yaml.v3 with go.yaml.in/yaml/v4.
# https://github.com/suzuki-shunsuke/ghtkn-go-sdk/pull/551

files=$(git grep -l '"gopkg.in/yaml.v3"' -- '*.go' || :)
if [ -z "$files" ]; then
	echo "gopkg.in/yaml.v3 isn't imported" >&2
	exit 1
fi

echo "$files" | while read -r file; do
	sed -i.bak 's|"gopkg.in/yaml.v3"|"go.yaml.in/yaml/v4"|' "$file"
	rm "$file.bak"
	# Sort imports
	gofmt -w "$file"
done

go get go.yaml.in/yaml/v4@v4.0.0
go mod tidy

# Skip the repository if the change breaks the build or tests.
go build ./...
# GITHUB_TOKEN for multi-gitter affects some tests.
env -u GITHUB_TOKEN go test ./...
