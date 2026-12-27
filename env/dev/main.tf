module "azurerm_resource_group" {
   source = "../../child_module/azurerm_resource_group"
   rgs = var.resource_group
}
# resource group change for just handson
module "vnet" {
  depends_on = [module.azurerm_resource_group]
  source = "../../child_module/azurerm_vnet"
  vnet = var.vnet
}


module "subnet" {
    depends_on = [ module.vnet ]
   source = "../../child_module/azurerm_subnet"
   subnet = var.subnet
}

module "vm" {
    depends_on = [ module.subnet ]
   source = "../../child_module/azurerm_vm"
   vm = var.vm
}
