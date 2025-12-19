variable "location" {}
variable "resource_group_name" {}

variable "vnet_name" {}
variable "vnet_cidr" {}
variable "subnet_name" {}
variable "subnet_cidr" {}

variable "lb_name" {}
variable "pip_name" {}

variable "vmss_name" {}
variable "vm_size" {}
variable "instance_count" {}




variable "my_public_ip" {
  description = "Your public IP in CIDR format"
  type        = string
}

variable "key_vault_name" {}
variable "key_vault_rg" {}