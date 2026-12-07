---
name: kubernetes-config
description: Write and review Kubernetes manifests, Helm charts and Kustomize overlays for production readiness — resources, probes, security context, config/secrets, rollout and availability. Use when adding or changing deployments, services, ingress, HPA, or reviewing GitOps changes.
---

# Kubernetes configuration

## Workload checklist (Deployment / StatefulSet)

- **Image:** immutable tag or digest, never `latest`. `imagePullPolicy` appropriate.
- **Resources:** CPU/memory `requests` on every container; memory `limits` set; CPU limits only if you understand the throttling trade-off.
- **Probes:**
  - `readinessProbe` — can serve traffic now (may check critical dependencies lightly).
  - `livenessProbe` — process is stuck; never depends on downstream services; generous thresholds.
  - `startupProbe` for slow starters instead of a huge liveness delay.
- **Availability:** `replicas >= 2` for anything user-facing; `PodDisruptionBudget`; topology spread or anti-affinity across nodes/zones.
- **Rollout:** `RollingUpdate` with `maxUnavailable: 0` for critical services; app handles `SIGTERM` gracefully; `terminationGracePeriodSeconds` covers in-flight work; consider a `preStop` sleep so endpoints deregister first.
- **Security context:** `runAsNonRoot: true`, `readOnlyRootFilesystem: true`, `allowPrivilegeEscalation: false`, drop all capabilities; no `hostPath`/`hostNetwork` without justification.
- **Service account:** dedicated, least-privilege RBAC; `automountServiceAccountToken: false` if the pod does not call the API.

## Config and secrets

- ConfigMaps for non-sensitive config; Secrets from an external manager (External Secrets, Sealed Secrets, SOPS) — never plain secrets in git.
- Roll pods on config change (checksum annotation in Helm, or hash suffix in Kustomize).

## Networking

- `NetworkPolicy` default-deny with explicit allows where the cluster supports it.
- Ingress: TLS everywhere; timeouts and body-size limits set deliberately.

## Scaling

- HPA on a metric that tracks load (CPU, RPS, queue depth); `minReplicas` covers baseline + one failure.
- Requests must be realistic, or both HPA and the scheduler make bad decisions.

## Overlays / environments

- Base holds what is common; overlays change only what differs (replicas, resources, hostnames, config values).
- Diff the rendered output (`kustomize build`, `helm template`) before and after a change; review the rendered diff, not just the source.

## Review output

List each issue with the manifest path, the risk (outage, security, cost) and the fix. Flag any change that affects production namespaces explicitly.
