resource_groups = {
  nextops = {
    name     = "rg-nextops-qa"
    location = "East US"
  }
}

vnets = {
  nextops = {
    name                = "vnet-nextops-qa"
    location            = "East US"
    resource_group_name = "rg-nextops-qa"
    address_space       = ["10.30.0.0/16"]
  }
}

subnets = {
  nextops = {
    name                 = "snet-nextops-qa"
    resource_group_name  = "rg-nextops-qa"
    virtual_network_name = "vnet-nextops-qa"
    address_prefixes     = ["10.30.1.0/24"]
  }
}

linux_vms = {
  nextops = {
    name                        = "vm-nextops-qa"
    location                    = "East US"
    resource_group_name         = "rg-nextops-qa"
    size                        = "Standard_B1s"
    admin_username              = "nextopsadmin"
    admin_password              = "Nextops@123"
    network_interface_name      = "nic-nextops-qa"
    public_ip_name              = "pip-nextops-qa"
    network_security_group_name = "nsg-nextops-qa"
    ssh_source_address_prefix   = "171.79.45.152/32"
    subnet_name                 = "snet-nextops-qa"
    subnet_resource_group_name  = "rg-nextops-qa"
    virtual_network_name        = "vnet-nextops-qa"
    os_disk_name                = "osdisk-nextops-qa"
    image_publisher             = "Canonical"
    image_offer                 = "0001-com-ubuntu-server-jammy"
    image_sku                   = "22_04-lts-gen2"
    image_version               = "latest"
  }
}
