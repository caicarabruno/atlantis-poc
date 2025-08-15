#!/usr/bin/env bash
set -euo pipefail
kubectl -n atlantis port-forward svc/atlantis 4141:80
