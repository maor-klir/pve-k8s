# Proxmox VE K3s VM configuration variables
k3s_vm_dns = {
  domain  = ".local"
  servers = ["1.1.1.1", "8.8.8.8"]
}

cloud_init_template_vars = {
  k3s_vm_user    = "k3s"
  k3s_public_key = var.k3s_public_key
}

# Environment name
environment = "testing"
