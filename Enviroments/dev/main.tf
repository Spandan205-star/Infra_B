module "rgs" {
    source = "../../modules/Azurerm_gr"
    resource_groups = var.resource_groups
  
}

module "vnet" {
source = "../../modules/Azurerm_vnet"
vnet = var.vnet
depends_on = [module.rgs]

}

module "public_ip" {
    source = "../../modules/Azurerm_PIP"
    public_ip = var.public_ip
    depends_on = [module.rgs]
  
}



module "nic" {
    source = "../../modules/Azurerm_NIC"
    nicvm = var.nicvm
    depends_on = [module.rgs, module.vnet, module.public_ip]
  
}

module "vm" {
    source = "../../modules/Azurerm_VM"
    linuxvm = var.linuxvm
    depends_on = [module.nic]
  
}

module "keyvault" {
    source = "../../modules/Azrurerm_Keyvault"
    key_vaults = var.key_vaults
    depends_on = [module.rgs]
  
}