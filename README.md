# incident-brain

> Service Owners use the service to rank likely blast radius across Kubernetes event floods, so postmortem timelines are assembled while the incident runs.

**Domain:** aiops | **Complexity:** expert | **Stack:** Python, PyTorch, Kafka, ClickHouse, OpenTelemetry, Tempo, Grafana

| | |
|---|---|
| Use case | Service Owners use the service to rank likely blast radius across Kubernetes event floods, so postmortem timelines are assembled while the incident runs. |
| Pain point | On-call shifts start with dozens of alerts that describe symptoms, not the owning failure. |
| Success metric | Generate a complete incident timeline within 2 minutes of resolution. |
| Cost | $0/mo on Fly.io |

## Why this exists

On-call shifts start with dozens of alerts that describe symptoms, not the owning failure.. Service Owners use the service to rank likely blast radius across Kubernetes event floods, so postmortem timelines are assembled while the incident runs.

> This tool reduces alert fatigue and helps ops teams find root cause faster with automated analysis. For this implementation, the service is designed to remove the operational friction behind Service Owners use the service to rank likely blast radius across Kubernetes event floods, so postmortem timelines are assembled while the incident runs..

## What this product does

This project ships a production-oriented service that exposes health, readiness, observability, and domain-specific endpoints for Service Owners use the service to rank likely blast radius across Kubernetes event floods, so postmortem timelines are assembled while the incident runs.. The implementation is intended to be deployed behind Kubernetes with secure defaults, CI validation, and rollback-ready manifests.

## Quick start

```bash
docker build -t incident-brain:local .
docker run -p 8080:8080 incident-brain:local
curl http://localhost:8080/healthz
```

## Architecture

```
GitHub CI -> Container Registry -> Kubernetes -> Python -> Operators / SRE
```

See `docs/ARCHITECTURE.md`

## Infrastructure

Full spec: `terraform/INFRA_REQUIREMENTS.md`

TL;DR: K8s cluster, 2-10 pods HPA, $0 on Fly.io

## Docs

- `docs/ARCHITECTURE.md` - components, tradeoffs
- `docs/DESIGN_DISCUSSION.md` - how we decided to build this
- `docs/DEPLOYMENT.md` - GitOps, rollback
- `docs/SECURITY.md` - threat model
- `docs/TROUBLESHOOTING.md` - 3am runbook
- `terraform/INFRA_REQUIREMENTS.md` - **infra: CPU/RAM/storage/cost**

Interview prep: `interview/`
