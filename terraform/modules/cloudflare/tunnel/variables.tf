variable "account_id" {
  description = "Cloudflare account ID"
  type        = string
  nullable    = false
}

variable "name" {
  description = "Cloudflare Tunnel name"
  type        = string
  nullable    = false
}

variable "ingress" {
  description = "Tunnel ingress rules"
  type = list(object({
    hostname = optional(string)
    service  = string
    path     = optional(string)
    origin_request = optional(object({
      no_tls_verify = optional(bool)
    }))
  }))
  nullable = false
}
