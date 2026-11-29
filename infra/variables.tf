variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "eastus"
}

variable "node_vm_size" {
  description = "VM size for the AKS node"
  type        = string
  default     = "Standard_D2as_v7"
}
