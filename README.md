# Homelab

GitOps-managed k3s homelab. Made for personal use and experiments with self-hosted apps. Will continue to evolve over time as I find unique things to experiment with.

## Stack

| Component | Technology |
| :--- | :--- |
| **Cluster** | k3s (1 control plane, 2 workers) |
| **GitOps** | ArgoCD |
| **Secrets** | Bitnami Sealed Secrets |
| **Ingress & TLS** | Traefik, `cert-manager` (Cloudflare DNS-01) |
| **Public access** | `cloudflared` (Cloudflare Tunnel) |
| **Monitoring** | Grafana. Prometheus |
| **Storage** | NFS (`csi-driver-nfs`) |

## Applications

| App | Description |
| :--- | :--- |
| **BentoPDF** | Browser-based PDF toolkit |
| **Hermes Agent** | Nous Research agent running as a Discord gateway |
| **Syncthing** | Continuous file synchronization |
