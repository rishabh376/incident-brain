#!/usr/bin/env bash
set -euo pipefail
kubectl rollout undo deploy/incident-brain
