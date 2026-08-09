# ☸️ devops-kubernetes — Kubernetes Execution Repository

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Learning Hub](https://img.shields.io/badge/DevOps-Learning%20Hub-blue.svg)](https://github.com/shubhu-io/devops-learning)

Production Kubernetes manifests, automation scripts, and cluster management tools. Covers Deployment, Service, Ingress, ConfigMap, Secret, HPA, and namespace management for real-world workloads.

---

## ⚡ Quick Start

```bash
git clone https://github.com/shubhu-io/devops-kubernetes.git
cd devops-kubernetes
chmod +x setup.sh
./setup.sh          # Installs kubectl, Helm, k9s, kubectx

# Apply all manifests
kubectl apply -f manifests/
kubectl get pods -n default
```

---

## 📂 Repository Structure

```
devops-kubernetes/
├── setup.sh                             # kubectl + Helm + k9s installer
├── uninstall.sh                         # Remove kubectl tools
└── manifests/
    ├── deployment.yaml                  # Nginx Deployment with replicas & resource limits
    ├── service.yaml                     # ClusterIP + NodePort Service
    ├── ingress.yaml                     # Nginx Ingress controller rule
    ├── configmap.yaml                   # Application ConfigMap
    └── secret.example.yaml             # Secret template (base64-encoded values)
```

---

## 🛠️ Manifests Reference

| Manifest | Kind | Description |
|----------|------|-------------|
| `deployment.yaml` | Deployment | 2-replica Nginx with CPU/memory limits |
| `service.yaml` | Service | ClusterIP + NodePort (port 80 → 30080) |
| `ingress.yaml` | Ingress | Path-based routing via Nginx Ingress |
| `configmap.yaml` | ConfigMap | App config as env vars or mounted files |
| `secret.example.yaml` | Secret | Template for DB passwords, API keys |

---

## 🔧 Common kubectl Commands

```bash
# Apply & verify
kubectl apply -f manifests/deployment.yaml
kubectl get pods -o wide
kubectl describe pod <pod-name>
kubectl logs <pod-name> --follow

# Scale
kubectl scale deployment/myapp --replicas=5

# Exec into a pod
kubectl exec -it <pod-name> -- /bin/sh

# Port forward for local testing
kubectl port-forward svc/myapp 8080:80

# Delete all resources
kubectl delete -f manifests/
```

---

## 📚 Learning Hub

For Kubernetes architecture, networking, RBAC, and scheduling theory, visit the [DevOps Learning Hub](https://github.com/shubhu-io/devops-learning).

---

## 📄 License

Licensed under [MIT](LICENSE).
