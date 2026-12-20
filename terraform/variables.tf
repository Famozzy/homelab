variable "proxmox_api_token" {
  type      = string
  sensitive = true
  nullable  = false
}

variable "proxmox_endpoint" {
  type    = string
  default = "https://pve.famozzy.labs:8006"
}
