resource_groups = {
  R1 = {
    name     = "rg-dev-001"
    location = "East US"
    managed_by = "team-dev"
    tags     = {
      environment = "dev"
      project     = "project-dev"
    }
    
  }
R2 = {
    name     = "rg-test-001"
    location = "East US"
    managed_by = "team-test"
    tags     = {
      environment = "test"
      project     = "project-dev"
    }
    
}
}

vnet  = {
  vnet1 = {
    name = "vnet001"
    location = "East US"
    resource_group_name = "rg-dev-001"
    address_space = ["10.0.0.0/16"]
    subnets = { 
      subnetdev1 = {
     name = "subnet001"
      address_prefixes = ["10.0.0.0/24"]
      } 
     
  }
    tags = {
      environment = "dev"
      project     = "project-dev"
    }
  }
vnet2 = {
    name = "vnet002"
    location = "East US"
    resource_group_name = "rg-dev-001"
    address_space = ["10.0.0.0/16"]
    subnets = {  
      subnet1 = {
      name = "subnet001"
      address_prefixes = ["10.0.0.0/24"]
      }
      subnet2 = {
        name = "subnet002"
      address_prefixes = ["10.0.0.0/26"]
      }

      
  }

    tags = {
      environment = "dev"
      project     = "project-dev"
    }
  }

}

linuxvm ={
  vm1 ={
    key_vault_name = "Key-RG001"
    key_vault_resource_group = "Key-RG"
    admin_username = "username"
    admin_password  = "password"
    vm_name = "linuxvm001"
    resource_group_name = "rg-dev-001"
    location = "East US"
    vm_size = "Standard_B1s"
    os_disks = [
      {
        caching = "ReadWrite"
        storage_account_type = "Standard_LRS"
      }
    ]
    source_image_references = [
      {
        publisher = "Canonical"
        offer     = "UbuntuServer"
        sku       = "18.04-LTS"
        version   = "latest"
      }
    ]
    nic_name = "nic-dev-001"

  }
  vm2 = {
    key_vault_name = "Key-RG001"
    key_vault_resource_group = "Key-RG"
    admin_username = "username1"
    admin_password  = "password1"
    vm_name = "linuxvm002"
    resource_group_name = "rg-dev-001"
    location = "East US"
    vm_size = "Standard_B2s"
    os_disks = [
      {
        caching = "ReadOnly"
        storage_account_type = "Premium_LRS"
      }
    ]
    source_image_references = [
      {
        publisher = "Canonical"
        offer     = "UbuntuServer"
        sku       = "20.04-LTS"
        version   = "latest"
      }
    ]
     nic_name = "nic-dev-002"
  }
  
}

nicvm = {
  nic1 = {
    nic_name            = "nic-dev-001"
    location            = "East US"
    resource_group_name = "rg-dev-001"
    ip_configurations   = [
      {
        name                          = "ipconfig1"
        private_ip_address_allocation = "Dynamic"
        public_ip = "pip-dev-001"
      }

    ]
    subnet_name          = "subnet001"
    vnet_name            = "vnet001"
    public_ip_name      = "pip-dev-001"
  }
  
 nic2 = {
    nic_name            = "nic-dev-002"
    location            = "East US"
    resource_group_name = "rg-dev-001"
    ip_configurations   = [
      {
        name                          = "ipconfig1"
        private_ip_address_allocation = "Static"
        public_ip = "pip-dev-002"
      }
    ]
    subnet_name          = "subnet002"
    vnet_name            = "vnet002"
    public_ip_name      = "pip-dev-002"
  }

}

public_ip = {
  pip1 = {
    name                = "pip-dev-001"
    resource_group_name = "rg-dev-001"
    location            = "East US"
    allocation_method   = "Static"
    tags = {
      environment = "dev"
      project     = "project-dev"
    }
  }
 pip2 = {
    name                = "pip-dev-002"
    resource_group_name = "rg-dev-001"
    location            = "East US"
    allocation_method   = "Static"
    tags = {
      environment = "dev"
      project     = "project-dev"
    }
  }

}

key_vaults = {
  kv1 = {
    name                       = "Key-RG001"
    location                   = "East US"
    resource_group_name        = "Key-RG"
    enabled_for_disk_encryption = true
    tenant_id                  = "your-tenant-id"
    soft_delete_retention_days  = 7
    purge_protection_enabled    = false
    sku_name                   = "standard"
  }
  kv2 = {
    name                       = "Key-RG002"
    location                   = "East US"
    resource_group_name        = "Key-RG"
    enabled_for_disk_encryption = false
    tenant_id                  = "your-tenant-id"
    soft_delete_retention_days  = 14
    purge_protection_enabled    = true
    sku_name                   = "premium"
  }
}