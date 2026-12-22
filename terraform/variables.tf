variable "ssh_public_key" {
  sensitive = true
}

variable "cloudflare_api_token" {
  sensitive = true
}

variable "cloudflare_account_id" {
  sensitive = true
}

variable "cloudflare_zone_id" {
  sensitive = true
}

variable "home_ip" {
  sensitive = true
}

variable "email" {
  sensitive = true
}

variable "windows_server_password" {
  sensitive = true
}

variable "azure_subscription_id" {
  sensitive = true
}

variable "driving_lab_address" {
  type        = string
  sensitive   = true
  nullable    = false
  description = "LAN IPv4 address of the Windows host serving Driving Lab."

  validation {
    condition     = can(cidrnetmask("${var.driving_lab_address}/32"))
    error_message = "Set the DRIVING_LAB_ADDRESS repository secret to the Driving Lab host's LAN IPv4 address."
  }
}

variable "poster_emails" {
  type        = list(string)
  sensitive   = true
  description = "Email allowlist for the poster-generator app."
  default     = []
}
