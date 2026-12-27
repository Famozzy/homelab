output "tunnel_id" {
  description = "Cloudflare Tunnel ID"
  value       = cloudflare_zero_trust_tunnel_cloudflared.tunnel.id
}

output "name" {
  description = "Cloudflare Tunnel name"
  value       = var.name
}

output "tunnel_cname" {
  description = "CNAME target for routing DNS records to the tunnel"
  value       = "${cloudflare_zero_trust_tunnel_cloudflared.tunnel.id}.cfargotunnel.com"
}
