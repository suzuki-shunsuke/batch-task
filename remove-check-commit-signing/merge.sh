#!/usr/bin/env bash

set -eu

# Usage: bash merge.sh <owner>
owner=$1

cd "$(dirname "$0")"

repos=()
while read -r repo; do
	repos+=(--repo "$repo")
done < <(grep "^${owner}/" repos.txt)

ghtkn exec -e "GITHUB_TOKEN:$owner/write" -- multi-gitter merge \
	--config config.yaml \
	"${repos[@]}"
