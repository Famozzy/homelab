variable "account_id" {
  description = "Cloudflare account ID"
  type        = string
  nullable    = false
}

variable "name" {
  description = "Identity provider name"
  type        = string
  nullable    = false
}

variable "type" {
  description = "Identity provider type e.g github"
  type        = string
  nullable    = false
}

variable "client_id" {
  description = "OAuth client ID for the identity provider"
  type        = string
  sensitive   = true
  nullable    = false
}

variable "client_secret" {
  description = "OAuth client secret for the identity provider"
  type        = string
  sensitive   = true
  default     = null
}
