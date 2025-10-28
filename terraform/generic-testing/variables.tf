variable "pve_node_name" {
  type        = string
  description = "The node name for the Proxmox Virtual Environment API"
  default     = "pve-01"
}

variable "proxmox_ssh_key_content" {
  type        = string
  description = "SSH private key content with escaped newlines"
  sensitive   = true
}
