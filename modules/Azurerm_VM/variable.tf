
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