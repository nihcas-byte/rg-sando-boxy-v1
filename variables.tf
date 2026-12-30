variable "resource_groups" {
  description = "Map of Azure resource groups to manage."
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string))
  }))
}

variable "virtual_networks" {
  description = "Map of Azure virtual networks and their subnets."
  type = map(object({
    name               = string
    resource_group_key = string
    location           = string
    address_space      = list(string)
    dns_servers        = optional(list(string))
    tags               = optional(map(string))
    subnets = optional(map(object({
      name                            = string
      address_prefixes                = list(string)
      default_outbound_access_enabled = optional(bool, false)
      delegations = optional(list(object({
        name         = string
        service_name = string
        actions      = optional(list(string))
      })), [])
    })), {})
  }))
}
