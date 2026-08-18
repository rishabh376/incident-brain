# Security - incident-brain

What we do:
- Trivy scan in CI - blocks HIGH/CRITICAL
- Cosign sign images
- Non-root UID 10001, readOnlyRootFilesystem
- NetworkPolicy default-deny
- RBAC least-privilege
- Secrets via External Secrets / Vault (not in git)
- Dependabot + CodeQL on

Threat model: On-call shifts start with dozens of alerts that describe symptoms, not the owning failure.

We protect the observability pipeline and limit noisy automation so the system helps instead of distracting.
