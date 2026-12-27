resource_group = {
  prod-rg = {
    name     = "prod-rg"
    location = "Central India"
  }
}

vm = {
  prod-vm = {
    name                 = "prod-frontend-vm"
    nic_name             = "prod-frontend-nic"
    resource_group_name  = "prod-rg"
    location             = "Central India"
    vm_size              = "Standard_B2ats_v2"
    pip_name             = "prod-frontend-pip"
    allocation_method = "Static"
    sku               = "Standard"
    subnet_name          = "prod-subnet"
    virtual_network_name = "prod-vnet"

    admin_username = "kina"
    admin_password = "Password@123"
  }
}

vnet = {
  prod = {
    name                = "prod-vnet"
    resource_group_name = "prod-rg"
    location            = "Central India"
    address_space       = ["10.2.0.0/16"]
  }
}

subnet = {
  prod = {
    name                 = "prod-subnet"
    resource_group_name  = "prod-rg"
    virtual_network_name = "prod-vnet"
    address_prefixes     = ["10.2.1.0/24"]
    location             = "Central India"
    nsg_name             = "prod-frontend-nsg"

    rules = {
      http = {
        name     = "Allow-HTTP"
        priority = 100
        port     = "80"
        source   = "*"
      }

      https = {
        name     = "Allow-HTTPS"
        priority = 110
        port     = "443"
        source   = "*"
      }

      ssh = {
        name     = "Allow-SSH"
        priority = 120
        port     = "22"
        source   = "152.56.165.236/32"
      }
    }
  }
}