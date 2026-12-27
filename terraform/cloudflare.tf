module "cloudflare_tunnel" {
  source = "./modules/cloudflare/tunnel"

  account_id = var.cloudflare_account_id
  name       = "homelab"

  ingress = [
    {
      hostname = "dash.famozzy.dev"
      service  = "http://grafana.monitoring.svc.cluster.local:3000"
    },
    {
      hostname = "pdf.famozzy.dev"
      service  = "http://bento-pdf.default.svc.cluster.local:8080"
    },
    {
      hostname = "argocd.famozzy.dev"
      service  = "https://argocd-server.argocd.svc.cluster.local:443"
      origin_request = {
        no_tls_verify = true
      }
    },
    {
      service = "http_status:404"
    },
  ]
}
