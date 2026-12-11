#!/usr/bin/env bash
# Runs the end-to-end tests in containers (Postgres, the app built from this checkout, Playwright)
# on a fresh database; nothing but Docker is needed. Arguments go to `playwright test`:
#   scripts/e2e-docker.sh                      the whole journey
#   scripts/e2e-docker.sh -g customers         tests by title (they build on each other, so later ones may need earlier ones)
# Reports and traces end up in e2e/test-results and e2e/playwright-report.
set -euo pipefail
cd "$(dirname "$0")/.."
COMPOSE=(docker compose -f e2e/docker-compose.yml)
trap '"${COMPOSE[@]}" down -v --remove-orphans >/dev/null 2>&1' EXIT
rm -rf e2e/test-results
export E2E_ARGS="$*"
"${COMPOSE[@]}" up --build --abort-on-container-exit --exit-code-from runner
