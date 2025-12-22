# Variable definitions for Proxmox Virtual Environment (PVE) setup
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

# K3s cluster configuration variables
variable "environment" {
  description = "Environment name"
  type        = string
  # validation {
  #   condition     = contains(["qa", "prod"], var.environment)
  #   error_message = "Environment must be either 'qa' or 'prod'."
  # }
}

variable "control_plane_count" {
  description = "Number of control plane nodes"
  type        = number
  default     = 1
}

variable "worker_count" {
  description = "Number of worker nodes"
  type        = number
  default     = 3
}

variable "base_ip_address" {
  description = "Base IP address for the VMs"
  type        = string
}

variable "vm_id_start" {
  description = "Starting VM ID for the VMs"
  type        = number
}

variable "pve_nodes" {
  description = "List of Proxmox node names for VM placement"
  type        = list(string)
}

variable "control_plane_memory" {
  description = "Memory allocation for control plane nodes in MB"
  type        = number
  default     = 16384
}

variable "control_plane_cores" {
  description = "CPU cores for control plane nodes"
  type        = number
  default     = 2
}

variable "worker_memory" {
  description = "Memory allocation for worker nodes in MB"
  type        = number
  default     = 8192
}

variable "worker_cores" {
  description = "CPU cores for worker nodes"
  type        = number
  default     = 2
}

variable "gateway" {
  description = "Default gateway for VMs"
  type        = string
  default     = "192.168.0.1"
}

variable "subnet_mask" {
  description = "Subnet mask in CIDR notation"
  type        = string
  default     = "24"
}

# cloud-init variables
variable "user_data_general" {
  description = "Cloud-init general user data template file path"
  type        = string
  default     = "cloud-init/general.yaml.tftpl"
}

variable "user_data_control_plane" {
  description = "Cloud-init user data template for control-plane nodes"
  type        = string
  default     = "cloud-init/control-plane.yaml.tftpl"
}

variable "user_data_worker" {
  description = "Cloud-init user data template for worker nodes"
  type        = string
  default     = "cloud-init/worker.yaml.tftpl"
}

variable "user_data_template_vars" {
  description = "Variables to pass to user-data template"
  type = object({
    k3s_vm_user    = string
    k3s_public_key = string
  })
}

variable "k3s_vm_dns" {
  description = "DNS configuration for K3s VMs"
  type = object({
    domain  = string
    servers = list(string)
  })
}
