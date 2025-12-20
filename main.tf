provider "azurerm" {
  features {}
}


# Resource group module

module "resource-group" {
  source              = "git::https://github.com/chandanaputtap/Terraform_3tier_infra.git//modules/resource-group?ref=main"
  resource_group_name = var.resource_group_name
  location            = var.location
}


# Network module

module "network" {
  source              = "git::https://github.com/chandanaputtap/Terraform_3tier_infra.git//modules/network?ref=main"
  resource_group_name = module.resource-group.name
  location            = var.location
  vnet_name           = var.vnet_name
  vnet_cidr           = var.vnet_cidr
  subnet_name         = var.subnet_name
  subnet_cidr         = var.subnet_cidr
}

# NSG module

module "vmss_nsg" {
  source              = "git::https://github.com/chandanaputtap/Terraform_3tier_infra.git//modules/nsg?ref=main"
  name                = "vmss-nsg"
  location            = var.location
  resource_group_name = module.resource-group.name

  allowed_ip    = var.my_public_ip
  allowed_ports = ["22"]
}


# Key Vault Data Blocks

data "azurerm_key_vault" "kv" {
  name                = var.key_vault_name
  resource_group_name = var.key_vault_rg
}

data "azurerm_key_vault_secret" "vm_username" {
  name         = "vm-admin-username"
  key_vault_id = data.azurerm_key_vault.kv.id
}

data "azurerm_key_vault_secret" "vm_password" {
  name         = "vm-admin-password"
  key_vault_id = data.azurerm_key_vault.kv.id
}


# VMSS module

module "vmss" {
  source              = "git::https://github.com/chandanaputtap/Terraform_3tier_infra.git//modules/vmss?ref=main"
  resource_group_name = module.resource-group.name
  location            = var.location
  vmss_name           = var.vmss_name
  vm_size             = var.vm_size
  instance_count      = var.instance_count

  # Use Key Vault secrets here
  admin_username      = data.azurerm_key_vault_secret.vm_username.value
  admin_password      = data.azurerm_key_vault_secret.vm_password.value

  subnet_id           = module.network.subnet_id
  backend_pool_id     = module.loadbalancer.backend_pool_id
}


resource "azurerm_subnet_network_security_group_association" "vmss_subnet_nsg" {
  subnet_id                 = module.network.subnet_id
  network_security_group_id = module.vmss_nsg.nsg_id
}


# Load balancer module

module "loadbalancer" {
  source              = "git::https://github.com/chandanaputtap/Terraform_3tier_infra.git//modules/loadbalancer?ref=main"
  resource_group_name = module.resource-group.name
  location            = var.location
  lb_name             = var.lb_name
  pip_name            = var.pip_name
}
