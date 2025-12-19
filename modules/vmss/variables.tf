variable "resource_group_name" {}
variable "location" {}
variable "vmss_name" {}
variable "vm_size" {}
variable "instance_count" {}
variable "admin_username" {}
variable "admin_password" {
  sensitive = true
}
variable "subnet_id" {}
variable "backend_pool_id" {}
