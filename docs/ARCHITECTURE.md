# Architecture - incident-brain

> Service Owners use the service to rank likely blast radius across Kubernetes event floods, so postmortem timelines are assembled while the incident runs.

**Pain:** On-call shifts start with dozens of alerts that describe symptoms, not the owning failure.  
**Success metric:** Generate a complete incident timeline within 2 minutes of resolution.

## Decision log

We chose K8s + python because the service needs to be deployed, observed, and rolled back under real production conditions. The architecture reflects the operational problem behind Service Owners use the service to rank likely blast radius across Kubernetes event floods, so postmortem timelines are assembled while the incident runs.: we need something that ships quickly, is observable, and can be recovered without hand-waving.

We also prioritized We protect the observability pipeline and limit noisy automation so the system helps instead of distracting. and AIOps means actionable alerts, correlated incidents, and self-healing automation built around real production signals. so the architecture is built around real operational signal, not just feature scope.

See `docs/architecture/ADR-001-runtime-choice.md`

## Components

- python service with health, readiness, and domain-specific endpoints for Service Owners use the service to rank likely blast radius across Kubernetes event floods, so postmortem timelines are assembled while the incident runs.
- Prometheus metrics and structured logging for operators
- Docker image with non-root runtime and secure defaults
- K8s Deployment + HPA 2-10, 70% CPU
- GitOps (FluxCD) and rollback scripts
- The operational stack implied by the project: Python, PyTorch, Kafka, ClickHouse, OpenTelemetry, Tempo, Grafana

## Trade-offs

| Choice | Why | Cost |
|---|---|---|
| K8s over serverless | team expertise, portability, predictable ops | more YAML |
| Self-hosted observability | lower cost than SaaS alternatives | we run it |
| RollingUpdate first | simpler for v0.1, canary later | faster shipping |

## Data flow

```
Client -> Ingress -> Service -> Pod
Pod -> /metrics -> Prometheus -> Alertmanager -> Slack
Domain actions -> API -> logs/metrics -> operators
```

## Scaling

HPA 2-10 pods. Stateless. 50m/64Mi request.

## Why not...

- **Serverless?** Cold start would hurt the main user flow and violate the reliability target.
- **Managed SaaS only?** The project must remain cost-effective and under operational control.
