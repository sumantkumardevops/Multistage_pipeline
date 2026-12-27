resource_group = {
  dev-rg = {
    name     = "dev-rg"
    location = "Central India"
  }
}

vm = {
  dev-vm = {
    name                 = "dev-frontend-vm"
    nic_name             = "dev-frontend-nic"
    pip_name             = "dev-frontend-pip"
    resource_group_name  = "dev-rg"
    location             = "Central India"
    vm_size              = "Standard_B2ats_v2"

    allocation_method = "Static"
    sku               = "Standard"

    subnet_name          = "dev-subnet"
    virtual_network_name = "dev-vnet"

    admin_username = "kina"
    admin_password = "Password@123"
  }
}

vnet = {
  dev = {
    name                = "dev-vnet"
    resource_group_name = "dev-rg"
    location            = "Central India"
    address_space       = ["10.0.0.0/16"]
  }
}

subnet = {
  dev = {
    name                 = "dev-subnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.0.2.0/24"]
    location             = "Central India"
    nsg_name             = "dev-frontend-nsg"

    rules = {
      http = {
        name     = "Allow-HTTP"
        priority = 100
        port     = "80"
        source   = "*"
      }

      ssh = {
        name     = "Allow-SSH"
        priority = 110
        port     = "22"
        source   = "152.56.165.236/32"
      }
    }
  }
}
