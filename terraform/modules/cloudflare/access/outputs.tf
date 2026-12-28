output "policy_ids" {
  description = "Access policy IDs keyed by policy name"
  value       = { for name, policy in cloudflare_zero_trust_access_policy.policy : name => policy.id }
}

output "application_id" {
  description = "Access application ID"
  value       = cloudflare_zero_trust_access_application.app.id
}
