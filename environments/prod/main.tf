module "azurerm_resource_group" {
  source          = "../../modules/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "azurerm_vnet" {
  source = "../../modules/azurerm_vnet"
  vnets  = var.vnets

  depends_on = [module.azurerm_resource_group]
}

module "azurerm_snet" {
  source  = "../../modules/azurerm_snet"
  subnets = var.subnets

  depends_on = [module.azurerm_vnet]
}

module "azurerm_linux_vm" {
  source         = "../../modules/azurerm_linux_vm"
  linux_vms      = var.linux_vms
 

  depends_on = [module.azurerm_snet]
}
