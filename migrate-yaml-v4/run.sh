#!/usr/bin/env bash

set -eu

cd "$(dirname "$0")"

ghtkn exec -e "GITHUB_TOKEN:${GHTKN_APP:-suzuki-shunsuke/write}" -- multi-gitter run "$PWD/add.sh" \
	--config config.yaml \
	"$@"
