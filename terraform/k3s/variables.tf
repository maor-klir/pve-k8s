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

variable "k3s_vm_dns" {
  description = "DNS config for the K3s VMs"
  type = object({
    domain  = string
    servers = list(string)
  })
}

variable "k3s_vm_user" {
  description = "K3s VM username"
  type        = string
}

variable "k3s_public_key" {
  description = "K3s user public key"
  type        = string
}

# variable "cilium-cli-version" {
#   description = "Cilium CLI version"
#   type        = string
# }
