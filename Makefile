.PHONY: up down deploy pf logs

up:
	./scripts/kind-up.sh
	./scripts/deploy-atlantis.sh

down:
	./scripts/kind-down.sh

deploy:
	./scripts/deploy-atlantis.sh

pf:
	./scripts/port-forward.sh

logs:
	kubectl -n atlantis logs -f deploy/atlantis


ingress:
	kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml
	kubectl -n ingress-nginx rollout status deploy/ingress-nginx-controller
	kubectl apply -f k8s/atlantis-ingress.yaml