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

module "cloudflare_idp_github" {
  source = "./modules/cloudflare/identity_provider"

  account_id    = var.cloudflare_account_id
  name          = "Github"
  type          = "github"
  client_id     = var.cloudflare_github_client_id
  client_secret = var.cloudflare_github_client_secret
}

module "cloudflare_access" {
  source = "./modules/cloudflare/access"

  account_id            = var.cloudflare_account_id
  identity_provider_ids = [module.cloudflare_idp_github.id]

  application_name = "Homelab"
  application_destinations = [
    {
      type = "public"
      uri  = "dash.famozzy.dev"
    },
    {
      type = "public"
      uri  = "argocd.famozzy.dev"
    },
  ]

  policies = [
    {
      name             = "allow-github"
      decision         = "allow"
      session_duration = "6h"
      include = [
        { email = { email = "faidilf@proton.me" } },
      ]
    },
  ]
}
