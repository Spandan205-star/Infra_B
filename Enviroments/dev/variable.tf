variable "resource_groups" {
    description = "A map of resource group configurations"
    type = map(object({
      name = string
      location = string
      managed_by = optional(string)
      tags = optional(map(string))

    }))
  
}

variable "vnet" {
    description = "virtual network"
    type = map(object({
      name = string
      location = string
      resource_group_name = string
      address_space = list(string)
      subnets = map(object({   
        name = string
        address_prefixes = list(string)
      }))
        tags = map(string)
    }))
  
}


variable "linuxvm" {
    type = map(object({
        key_vault_name = string
        key_vault_resource_group = string
      vm_name = string
      resource_group_name = string
      location = string
        vm_size = string
        admin_username = string
        admin_password = string
        os_disks = list(object({
            caching = string
            storage_account_type = string
        }))
        source_image_references = list(object({
            publisher = string
            offer     = string
            sku       = string
            version   = string
        }))
        nic_name = string
    }))
  
}



variable "public_ip" {
    type = map(object({
        name                = string
        resource_group_name = string
        location            = string
        allocation_method   = string
         tags        = map(string)
    }))
  
}



variable "nicvm" {
    type = map(object({
        nic_name             = string
        location             = string
        resource_group_name  = string
        ip_configurations    = list(object({
            name                          = string
            private_ip_address_allocation = string

        }))
        subnet_name          = string
        vnet_name            = string
        public_ip_name      = string
      
    }))
  
}

variable "key_vaults" {
    type = map(object({
      name = string
      location = string
      resource_group_name = string
      enabled_for_disk_encryption = bool
        tenant_id = string
        soft_delete_retention_days = number
        purge_protection_enabled = bool
        sku_name = string

    }))
  
}