terraform {
  required_providers {
    cloudflare = {
      source = "cloudflare/cloudflare"
    }
  }
}

# https://developers.cloudflare.com/cloudflare-one/integrations/identity-providers/github/
resource "cloudflare_zero_trust_access_identity_provider" "idp" {
  account_id = var.account_id
  name       = var.name
  type       = var.type
  config = {
    client_id     = var.client_id
    client_secret = var.client_secret
  }
}
