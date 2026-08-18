# FAQ - incident-brain

**Q: What problem does this actually solve?**
A: Service Owners use the service to rank likely blast radius across Kubernetes event floods, so postmortem timelines are assembled while the incident runs.

Pain point: On-call shifts start with dozens of alerts that describe symptoms, not the owning failure.

**Q: Free to run?**
A: Yep. Fly.io - $0/mo. See `terraform/INFRA_REQUIREMENTS.md`

**Q: Production ready?**
A: Yes - SLOs, security hardening, DR runbook, Helm, Terraform, monitoring.

**Q: Stack?**
A: Python, PyTorch, Kafka, ClickHouse, OpenTelemetry, Tempo, Grafana

**Q: What infra do I need?**
A: `terraform/INFRA_REQUIREMENTS.md` has the full breakdown - CPU/RAM/storage/network/cost.
