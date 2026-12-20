variable "name" {
  description = "Container hostname"
  type        = string
  nullable    = false
}

variable "node_name" {
  description = "Proxmox node name"
  type        = string
  nullable    = false
}

variable "vm_id" {
  description = "Container VM ID"
  type        = number
  nullable    = false
}

variable "tags" {
  description = "List of tags for the container"
  type        = list(string)
  default     = []
}

variable "on_boot" {
  description = "Whether the container starts when the node boots"
  type        = bool
  default     = false
}

variable "cpus" {
  description = "Number of CPU cores"
  type        = number
  default     = 1
}

variable "memory_mb" {
  description = "Dedicated memory in MB"
  type        = number
  default     = 512
}

variable "disk_size_gb" {
  description = "Root filesystem size in GB"
  type        = number
  default     = 8
}

variable "unprivileged" {
  description = "Whether the container runs unprivileged"
  type        = bool
  default     = true
}

variable "ipv4_address" {
  description = "Container IPv4 address in CIDR notation e.g., 10.10.10.10/24"
  type        = string
  nullable    = false
}

variable "ipv4_gateway" {
  description = "Container IPv4 gateway"
  type        = string
  nullable    = false
}

variable "ssh_public_keys" {
  description = "SSH public keys"
  type        = list(string)
  nullable    = false
}

variable "features" {
  description = "Container features configuration"
  type = object({
    mount   = optional(list(string), [])
    nesting = optional(bool, false)
  })
  default = null
}

variable "mount_points" {
  description = "Additional mount points for the container"
  type = list(object({
    path   = string
    size   = number
    backup = optional(bool, true)
  }))
  default = []
}

variable "device_passthrough" {
  description = "Host device paths passed through to the container"
  type        = list(string)
  default     = []
}
