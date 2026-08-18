# Operations Runbook - incident-brain

Service Owners use the service to rank likely blast radius across Kubernetes event floods, so postmortem timelines are assembled while the incident runs.

**On-call? Read this first.**

## Deploy
```
kubectl apply -k k8s/ -n incident-brain
kubectl rollout status deploy/incident-brain -n incident-brain
```

## Rollback (when things go red)
```
./scripts/rollback.sh
# usually < 30sec
```

## Scale up NOW
```
kubectl scale deploy/incident-brain --replicas=10 -n incident-brain
```

## Logs
```
kubectl logs -l app=incident-brain -n incident-brain -f --tail=200
```

## Crashloop?
```
kubectl describe pod -l app=incident-brain -n incident-brain
kubectl logs <pod> --previous -n incident-brain
```
90% of the time: missing env var in ConfigMap.

## Metrics
`curl localhost:8080/metrics` or Grafana dashboard in `monitoring/`

## DR / Failover
See `docs/DISASTER_RECOVERY.md` - RTO 15m

We actually tested this. 11 min.
