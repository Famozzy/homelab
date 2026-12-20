output "vm_id" {
  description = "VM ID in Proxmox"
  value       = proxmox_virtual_environment_vm.qemu.vm_id
}

output "name" {
  description = "VM name"
  value       = proxmox_virtual_environment_vm.qemu.name
}

output "ipv4_address" {
  description = "VM IPv4 address"
  value       = var.ipv4_address
}
