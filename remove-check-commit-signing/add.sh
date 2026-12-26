#!/usr/bin/env bash

set -eu

script_dir=$(cd "$(dirname "$0")" && pwd)
lock=.github/workflows/actions.lock
removed=false

# suzuki-shunsuke/tfaction-example uses check_commit_signing.yaml.
for name in check-commit-signing.yaml check_commit_signing.yaml; do
	file=.github/workflows/$name
	[ -f "$file" ] || continue
	rm "$file"
	removed=true

	# Remove only the entry of the workflow from the lockfile.
	# Don't run `gh actions-lock`, because it also rewrites refs of unrelated actions.
	# The entry has no dependency, so the result is same with `gh actions-lock` for this entry.
	entry="    '$file': []"
	if [ -f "$lock" ] && grep -qxF "$entry" "$lock"; then
		tmp=$(mktemp)
		grep -vxF "$entry" "$lock" >"$tmp"
		cat "$tmp" >"$lock"
		rm "$tmp"
	fi
done

if [ "$removed" = false ]; then
	echo "the workflow isn't found" >&2
	exit 1
fi

# README.md of suzuki-shunsuke/check-commit-signing-workflow refers to the removed file as an example.
if grep -qF "/check-commit-signing-workflow/refs/heads/main/.github/workflows/check-commit-signing.yaml" README.md 2>/dev/null; then
	cat "$script_dir/check-commit-signing-workflow-README.md" >README.md
fi
