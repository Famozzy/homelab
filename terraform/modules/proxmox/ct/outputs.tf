output "vm_id" {
  description = "Container VM ID in Proxmox"
  value       = proxmox_virtual_environment_container.lxc.vm_id
}

output "name" {
  description = "Container hostname"
  value       = var.name
}

output "ipv4_address" {
  description = "Container IPv4 address"
  value       = var.ipv4_address
}
