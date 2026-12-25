resource_groups = {
  nextops = {
    name     = "rg-nextops-dev"
    location = "East US"
  }
}

vnets = {
  nextops = {
    name                = "vnet-nextops-dev"
    location            = "East US"
    resource_group_name = "rg-nextops-dev"
    address_space       = ["10.10.0.0/16"]
  }
}

subnets = {
  nextops = {
    name                 = "snet-nextops-dev"
    resource_group_name  = "rg-nextops-dev"
    virtual_network_name = "vnet-nextops-dev"
    address_prefixes     = ["10.10.1.0/24"]
  }
}

linux_vms = {
  nextops = {
    name                        = "vm-nextops-dev"
    location                    = "East US"
    resource_group_name         = "rg-nextops-dev"
    size                        = "Standard_D2nds_v6"
    admin_username              = "nextopsadmin"
    admin_password              = "Nextops@123"
    network_interface_name      = "nic-nextops-dev"
    public_ip_name              = "pip-nextops-dev"
    network_security_group_name = "nsg-nextops-dev"
    ssh_source_address_prefix   = "*"
    subnet_name                 = "snet-nextops-dev"
    subnet_resource_group_name  = "rg-nextops-dev"
    virtual_network_name        = "vnet-nextops-dev"
    os_disk_name                = "osdisk-nextops-dev"
    image_publisher             = "Canonical"
    image_offer                 = "0001-com-ubuntu-server-jammy"
    image_sku                   = "22_04-lts-gen2"
    image_version               = "latest"
  }
}
