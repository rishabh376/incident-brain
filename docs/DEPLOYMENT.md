# Deployment - incident-brain

**Use case:** Service Owners use the service to rank likely blast radius across Kubernetes event floods, so postmortem timelines are assembled while the incident runs.

## Infra requirements
→ `terraform/INFRA_REQUIREMENTS.md` - CPU/RAM/storage/network/cost breakdown

## GitOps
Flux watches `main` and reconciles changes automatically.

## Rollback
```
./scripts/rollback.sh
kubectl rollout undo deploy/incident-brain -n incident-brain
```
Usually < 30 sec.

## Cost
Fly.io - $0/mo

We protect the observability pipeline and limit noisy automation so the system helps instead of distracting.
