#!/usr/bin/env bash
set -euo pipefail

# Load .env
if [ ! -f ".env" ]; then
  echo "Crie um arquivo .env com base em .env.example"
  exit 1
fi
set -a; source .env; set +a

kubectl apply -f k8s/ns.yaml

# Generate Secret from template
TMP="$(mktemp)"
sed \
  -e "s|__ATLANTIS_GH_USER__|${ATLANTIS_GH_USER}|g" \
  -e "s|__ATLANTIS_GH_TOKEN__|${ATLANTIS_GH_TOKEN}|g" \
  -e "s|__ATLANTIS_GH_WEBHOOK_SECRET__|${ATLANTIS_GH_WEBHOOK_SECRET}|g" \
  -e "s|__ATLANTIS_REPO_ALLOWLIST__|${ATLANTIS_REPO_ALLOWLIST}|g" \
  k8s/atlantis-secret.tmpl.yaml > "$TMP"

kubectl apply -f "$TMP"
rm -f "$TMP"

kubectl apply -f k8s/atlantis-deployment.yaml
kubectl apply -f k8s/atlantis-service.yaml


echo "Aguardando pods..."
kubectl -n atlantis rollout status deploy/atlantis
kubectl -n atlantis get svc atlantis
