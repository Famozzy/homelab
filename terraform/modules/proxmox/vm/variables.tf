variable "name" {
  description = "Proxmox VM name"
  type        = string
  nullable    = false
}

variable "node_name" {
  description = "Proxmox node name"
  type        = string
  nullable    = false
}

variable "vm_id" {
  description = "Proxmox VM ID"
  type        = number
  nullable    = false
}

variable "tags" {
  description = "List of tags for the VM"
  type        = list(string)
  default     = []
}

variable "on_boot" {
  description = "Whether the VM should start on boot"
  type        = bool
  default     = false
}

variable "cpus" {
  description = "The number of CPU cores for the VM"
  type        = number
  default     = 1
}

variable "memory_mb" {
  description = "The amount of memory in MB for the VM"
  type        = number
  default     = 1024
}

variable "disk_size_gb" {
  description = "Primary disk size in GB"
  type        = number
  default     = 32
}

variable "os_type" {
  description = "Proxmox operating system type"
  type        = string
  default     = "l26"
}

variable "ipv4_address" {
  description = "VM IPv4 address in CIDR notation, e.g. 10.10.10.10/24"
  type        = string
  nullable    = false
}

variable "ipv4_gateway" {
  description = "VM IPv4 gateway"
  type        = string
  nullable    = false
}

variable "ssh_public_keys" {
  description = "SSH public keys"
  type        = list(string)
  nullable    = false
}
