#!/usr/bin/env bash
# Configure (once) and run a GitHub Actions self-hosted runner.
# Never bake RUNNER_TOKEN into the image; pass it at container start.
set -euo pipefail

cd /home/runner/actions-runner

: "${RUNNER_URL:?Set RUNNER_URL (e.g. https://github.com/stratiflux or a repo URL)}"
: "${RUNNER_TOKEN:?Set RUNNER_TOKEN from GitHub Settings → Actions → Runners → New runner}"

RUNNER_NAME="${RUNNER_NAME:-stratisell-local-$(hostname)-$RANDOM}"
# Extra labels so workflows can pin: runs-on: [self-hosted, Linux, X64, stratisell]
RUNNER_LABELS="${RUNNER_LABELS:-stratisell}"
RUNNER_GROUP="${RUNNER_GROUP:-Default}"
RUNNER_WORKDIR="${RUNNER_WORKDIR:-_work}"
EPHEMERAL="${RUNNER_EPHEMERAL:-false}"

cleanup() {
  if [[ -f .runner ]]; then
    echo "Removing runner registration..."
    ./config.sh remove --token "${RUNNER_TOKEN}" || true
  fi
}
trap cleanup EXIT

if [[ ! -f .runner ]]; then
  echo "Configuring runner '${RUNNER_NAME}' against ${RUNNER_URL}"
  cfg=(
    ./config.sh
    --unattended
    --url "${RUNNER_URL}"
    --token "${RUNNER_TOKEN}"
    --name "${RUNNER_NAME}"
    --labels "${RUNNER_LABELS}"
    --work "${RUNNER_WORKDIR}"
    --runnergroup "${RUNNER_GROUP}"
    --replace
  )
  if [[ "${EPHEMERAL}" == "true" ]]; then
    cfg+=(--ephemeral)
  fi
  "${cfg[@]}"
fi

echo "Starting runner (labels: self-hosted,Linux,X64,${RUNNER_LABELS})"
exec ./run.sh
