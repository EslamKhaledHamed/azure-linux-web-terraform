variable "ssh_allowed_cidr" {
  description = "The only IP range allowed to log in over SSH, for example 203.0.113.10/32"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key that will be installed on the VM"
  type        = string
  default     = "~/.ssh/id_ed25519_azure_lab.pub"
}

variable "vm_size" {
  description = "Azure VM size. Small and cheap for a lab; availability varies by region."
  type        = string
  default     = "Standard_B1s"
}
