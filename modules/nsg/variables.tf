variable "name" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "allowed_ip" {
  description = "Public IP allowed to access VMSS"
  type        = string
}

variable "allowed_ports" {
  description = "Ports to allow from allowed IP"
  type        = list(string)
  default     = ["22"]
}
