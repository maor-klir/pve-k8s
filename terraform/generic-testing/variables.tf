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
