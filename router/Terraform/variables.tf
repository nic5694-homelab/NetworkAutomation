variable "unifi_api_url" {
  description = "ip address to the unifi router"
  type        = string
  nullable    = false
}
variable "unifi_api_key" {
  description = "api key generated during first initialization to bootstrap config"
  type        = string
  nullable    = false
  sensitive   = true
}