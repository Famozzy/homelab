terraform {
  required_providers {
    cloudflare = {
      source = "cloudflare/cloudflare"
    }
  }
}

resource "cloudflare_zero_trust_access_policy" "policy" {
  for_each = { for policy in var.policies : policy.name => policy }

  account_id       = var.account_id
  name             = each.value.name
  decision         = each.value.decision
  session_duration = each.value.session_duration
  include          = each.value.include
  exclude          = each.value.exclude
  require          = each.value.require
}

resource "cloudflare_zero_trust_access_application" "app" {
  account_id                 = var.account_id
  name                       = var.application_name
  type                       = "self_hosted"
  destinations               = var.application_destinations
  allowed_idps               = var.identity_provider_ids
  app_launcher_visible       = false
  http_only_cookie_attribute = true
  session_duration           = "24h"
  policies = [
    for index, policy in var.policies : {
      id         = cloudflare_zero_trust_access_policy.policy[policy.name].id
      precedence = index + 1
    }
  ]
}
