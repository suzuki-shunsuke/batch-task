#!/usr/bin/env bash

set -eu

# Usage: [REPOS_FILE=pilot.txt] bash run.sh <owner> [multi-gitter options...]
# The token of the owner's GitHub App is used, so repositories are processed per owner.
owner=$1
shift

cd "$(dirname "$0")"

repos=()
while read -r repo; do
	repos+=(--repo "$repo")
done < <(grep "^${owner}/" "${REPOS_FILE:-repos.txt}")

ghtkn exec -e "GITHUB_TOKEN:$owner/write" -- multi-gitter run "$PWD/add.sh" \
	--config config.yaml \
	"${repos[@]}" \
	"$@"
