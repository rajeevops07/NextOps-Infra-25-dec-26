resource_groups = {
  nextops = {
    name     = "rg-nextops-prod"
    location = "East US"
  }
}

vnets = {
  nextops = {
    name                = "vnet-nextops-prod"
    location            = "East US"
    resource_group_name = "rg-nextops-prod"
    address_space       = ["10.20.0.0/16"]
  }
}

subnets = {
  nextops = {
    name                 = "snet-nextops-prod"
    resource_group_name  = "rg-nextops-prod"
    virtual_network_name = "vnet-nextops-prod"
    address_prefixes     = ["10.20.1.0/24"]
  }
}

linux_vms = {
  nextops = {
    name                        = "vm-nextops-prod"
    location                    = "East US"
    resource_group_name         = "rg-nextops-prod"
    size                        = "Standard_B1s"
    admin_username              = "nextopsadmin"
    admin_password              = "Nextops@123"
    network_interface_name      = "nic-nextops-prod"
    public_ip_name              = "pip-nextops-prod"
    network_security_group_name = "nsg-nextops-prod"
    ssh_source_address_prefix   = "171.79.45.152/32"
    subnet_name                 = "snet-nextops-prod"
    subnet_resource_group_name  = "rg-nextops-prod"
    virtual_network_name        = "vnet-nextops-prod"
    os_disk_name                = "osdisk-nextops-prod"
    image_publisher             = "Canonical"
    image_offer                 = "0001-com-ubuntu-server-jammy"
    image_sku                   = "22_04-lts-gen2"
    image_version               = "latest"
  }
}
