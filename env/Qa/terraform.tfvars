resource_group = {
  qa-rg = {
    name     = "qa-rg"
    location = "Central India"
  }
}

vm = {
  qa-vm = {
    name                 = "qa-frontend-vm"
    nic_name             = "qa-frontend-nic"
    resource_group_name  = "qa-rg"
    location             = "Central India"
    vm_size              = "Standard_B2ats_v2"

    subnet_name          = "qa-subnet"
    virtual_network_name = "qa-vnet"

    admin_username = "kina"
    admin_password = "Password@123"
    pip_name             = "qa-frontend-pip"
    allocation_method = "Static"
    sku               = "Standard"
  }
}

vnet = {
  qa = {
    name                = "qa-vnet"
    resource_group_name = "qa-rg"
    location            = "Central India"
    address_space       = ["10.1.0.0/16"]
  }
}

subnet = {
  qa = {
    name                 = "qa-subnet"
    resource_group_name  = "qa-rg"
    virtual_network_name = "qa-vnet"
    address_prefixes     = ["10.1.3.0/24"]
    location             = "Central India"
    nsg_name             = "qa-frontend-nsg"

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