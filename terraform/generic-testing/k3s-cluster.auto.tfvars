# Environment name
environment = "testing"

# Proxmox VE K3s VM configuration variables
k3s_vm_dns = {
  domain  = "local"
  servers = ["1.1.1.1", "8.8.8.8"]
}

# K3s VM variables
vm_id_start  = 231
worker_count = 2
