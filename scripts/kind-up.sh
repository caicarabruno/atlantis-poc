#!/usr/bin/env bash
set -euo pipefail
kind get clusters | grep -q "^atlantis-poc$" || kind create cluster --config k8s/kind-cluster.yaml
kubectl cluster-info
