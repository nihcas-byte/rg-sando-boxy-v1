variable "name" {
  description = "Name of the virtual network."
  type        = string
}

variable "location" {
  description = "Azure region for the virtual network."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group containing the virtual network."
  type        = string
}

variable "address_space" {
  description = "CIDR address spaces for the virtual network."
  type        = list(string)
}

variable "dns_servers" {
  description = "Optional custom DNS servers for the virtual network."
  type        = list(string)
  default     = null
}

variable "tags" {
  description = "Optional tags to assign to the virtual network."
  type        = map(string)
  default     = null
}

variable "subnets" {
  description = "Map of subnets to manage inside the virtual network."
  type = map(object({
    name                            = string
    address_prefixes                = list(string)
    default_outbound_access_enabled = optional(bool, false)
    delegations = optional(list(object({
      name         = string
      service_name = string
      actions      = optional(list(string))
    })), [])
  }))
  default = {}
}
