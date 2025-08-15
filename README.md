# Atlantis + Kind PoC

Minimal PoC to demo Atlantis (Terraform plan/apply via PR) on a local Kind cluster.

## Quick start
```bash
cp .env.example .env               # fill required vars
make up                            # create cluster + deploy Atlantis
make pf                            # port-forward Atlantis to localhost:4141
./scripts/ngrok-start.sh           # expose http://localhost:4141 via ngrok
# set GitHub Webhook to https://<ngrok-domain>/events

# Test:
# - open a PR changing infra/envs/dev/main.tf
# - Atlantis will comment with the plan
# - comment: 'atlantis apply -p dev' to apply
```
