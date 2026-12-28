variable "account_id" {
  description = "Cloudflare account ID"
  type        = string
  nullable    = false
}

variable "identity_provider_ids" {
  description = "Access identity provider IDs"
  type        = list(string)
  nullable    = false
}

variable "policies" {
  description = "Access policies; list order determines application precedence"
  type = list(object({
    name             = string
    decision         = optional(string, "allow")
    session_duration = optional(string, "24h")
    include          = list(any)
    exclude          = optional(list(any), [])
    require          = optional(list(any), [])
  }))
  nullable = false
}

variable "application_name" {
  description = "Access application name"
  type        = string
  nullable    = false
}

variable "application_destinations" {
  description = "Public destinations secured by Access"
  type = list(object({
    type = string
    uri  = string
  }))
  nullable = false
}
