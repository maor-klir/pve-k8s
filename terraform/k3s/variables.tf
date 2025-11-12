variable "pve_node_name" {
  description = "The Proxmox Virtual Environment node name where VMs will be created"
  type        = map(string)
  default = {
    node_01 = "pve-01"
    node_02 = "pve-02"
    node_03 = "pve-03"
  }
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
