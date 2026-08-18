# Setup - incident-brain

Service Owners use the service to rank likely blast radius across Kubernetes event floods, so postmortem timelines are assembled while the incident runs.

1. **Infra first**: `cd terraform && terraform init && terraform apply`
2. `kubectl apply -k k8s/ -n incident-brain`
3. `kubectl port-forward svc/incident-brain 8080:80 -n incident-brain`
4. `curl localhost:8080/healthz`

Env vars: `PORT=8080`, `LOG_LEVEL=info`

AIOps means actionable alerts, correlated incidents, and self-healing automation built around real production signals.
