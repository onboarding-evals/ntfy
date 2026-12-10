#!/usr/bin/env bash
# Runs the race-enabled Go tests for every package except the server package and
# the non-package directories (test/examples/tools/web), mirroring the "rest"
# matrix leg of .github/workflows/test.yaml. When NTFY_TEST_DATABASE_URL is set
# the PostgreSQL-backed subtests run instead of being skipped.
set -eu
git config --global --add safe.directory '*' || true
make cli-deps-static-sites
go test -race $(go list -f '{{if or .TestGoFiles .XTestGoFiles}}{{.ImportPath}}{{end}}' ./... | grep -vE 'ntfy/v2/(test|examples|tools|web|server)$')
