resource_groups = {
  rg_lb_test = {
    name     = "rg-lb-15-Jun-2026"
    location = "centralindia"
    tags = {
      env       = "test"
      ManagedBy = "terraform"
    }
  }
  rg_dhe_2904 = {
    name     = "rg-dhe-2904"
    location = "centralindia"
  }
}

virtual_networks = {
  vnet_lb_test = {
    name               = "vnet-lb-test"
    resource_group_key = "rg_lb_test"
    location           = "centralindia"
    address_space      = ["10.0.0.0/16"]
    tags = {
      env       = "test"
      ManagedBy = "terraform"
    }

    subnets = {
      bastion = {
        name                            = "AzureBastionSubnet"
        address_prefixes                = ["10.0.1.0/26"]
        default_outbound_access_enabled = false
      }
      vm = {
        name                            = "vm-subnet"
        address_prefixes                = ["10.0.0.0/24"]
        default_outbound_access_enabled = false
      }
      vm-1 = {
        name                            = "vm-subnet-1"
        address_prefixes                = ["10.0.3.0/24"]
        default_outbound_access_enabled = false
      }
    }
  }
  vnet_network = {
    name               = "vnet-network"
    resource_group_key = "rg_dhe_2904"
    location           = "centralindia"
    address_space      = ["10.0.0.0/16"]
    dns_servers        = ["10.0.0.4", "10.0.0.5"]
    tags = {
      environment = "test"
    }

    subnets = {
      subnet1 = {
        name                            = "subnet1"
        address_prefixes                = ["10.0.1.0/24"]
        default_outbound_access_enabled = true
        delegations = [
          {
            name         = "delegation"
            service_name = "Microsoft.Web/serverFarms"
            actions      = ["Microsoft.Network/virtualNetworks/subnets/action"]
          }
        ]
      }
      subnet2 = {
        name                            = "subnet2"
        address_prefixes                = ["10.0.2.0/24"]
        default_outbound_access_enabled = true
      }
    }
  }
}
