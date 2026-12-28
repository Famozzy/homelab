variable "proxmox_api_token" {
  type      = string
  sensitive = true
  nullable  = false
}

variable "proxmox_endpoint" {
  type    = string
  default = "https://pve.famozzy.labs:8006"
}

variable "cloudflare_api_token" {
  type      = string
  sensitive = true
  nullable  = false
}

variable "cloudflare_account_id" {
  type     = string
  nullable = false
}

variable "cloudflare_github_client_id" {
  type      = string
  sensitive = true
  nullable  = false
}

variable "cloudflare_github_client_secret" {
  type      = string
  sensitive = true
}

variable "ssh_public_keys" {
  type     = list(string)
  nullable = false
}
