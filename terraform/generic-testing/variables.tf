variable "pve_node_name" {
  type        = string
  description = "The node name for the Proxmox Virtual Environment API"
  default     = "pve-01"
}

variable "private_ssh_key" {
  description = "The private SSH key content for accessing the Proxmox server"
  type        = string
  sensitive   = true
}
