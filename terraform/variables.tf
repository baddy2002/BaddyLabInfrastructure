variable "cloudflare_zone_id" { type = string }
variable "cloudflare_account_id" { type = string }
variable "cloudflare_email" { type = string }
variable "domain" { 
  type = string
  default = "tuodominio.it"
}
variable "cloudflare_api_token" {
  type        = string
  sensitive   = true
}