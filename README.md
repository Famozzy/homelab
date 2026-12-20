# Homelab

GitOps-managed k3s homelab running on Proxmox VE. Made for personal use and experiments with self-hosted apps. Will continue to evolve over time as I find unique things to experiment with.

## Stack

| Component | Technology |
| :--- | :--- |
| **Provisioning** | Proxmox VE, OpenTofu |
| **Configuration** | Ansible |
| **Cluster** | k3s (1 control plane, 2 workers) |
| **GitOps** | ArgoCD |
| **Secrets** | Bitnami Sealed Secrets |
| **Ingress & TLS** | Traefik, `cert-manager` (Cloudflare DNS-01) |
| **Public access** | `cloudflared` (Cloudflare Tunnel) |
| **Monitoring** | Grafana, Prometheus |
| **Storage** | NFS (`csi-driver-nfs`) |

## Infrastructure

| Host | Type | IP Address | Role |
| :--- | :--- | :--- | :--- |
| **k3s-master** | VM | 10.10.10.50 | k3s control plane |
| **k3s-worker1** | VM | 10.10.10.51 | k3s worker |
| **k3s-worker2** | VM | 10.10.10.52 | k3s worker |
| **nfs-server** | LXC | 10.10.10.20 | NFS server |

## Applications

| App | Description |
| :--- | :--- |
| **BentoPDF** | Browser-based PDF toolkit |
| **Hermes Agent** | Nous Research agent running as a Discord gateway |
| **Syncthing** | Continuous file synchronization |
