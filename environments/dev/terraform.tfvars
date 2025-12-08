resource_group_names = {
  rg1 = {
    rg_name  = "rg-lab"
    location = "uk south"
    tags = {
      application_type = "enterprise"
    }
  }
}

networks = {
  virtual_network1 = {
    vnet_name = "vnet-uksouth"
    rg_name   = "rg-lab"
    location  = "uksouth"
    vnet_cidr = ["10.0.0.0/16"]
    subnets = [
      {
        subnet_name = "frontend-subnet"
        subnet_cidr = ["10.0.1.0/24"]
      },
      {
        subnet_name = "backend-subnet"
        subnet_cidr = ["10.0.2.0/24"]
      }
    ]
  }
}


public_ip_addresses = {
  pip1 = {
    pip_name          = "todoapp_pip"
    rg_name           = "rg-lab"
    location          = "uk south"
    allocation_method = "Static"
  }

}


linux_vms = {
  vm1 = {
    nic_name       = "primary-nic"
    location       = "uk south"
    rg_name        = "rg-lab"
    subnet_name    = "frontend-subnet"
    vnet_name      = "vnet-uksouth"
    pip_name       = "todoapp_pip"
    vm_name        = "todoapp-vm-01"
    vm_size        = "Standard_F2"
    vm_username    = "devopsadmin"
    admin_password = "London@123"
  }
}
