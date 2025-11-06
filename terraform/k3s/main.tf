resource "proxmox_virtual_environment_vm" "k3s-cp-01" {
  name      = "k3s-cp-01"
  tags      = ["k3s", "control-plane"]
  node_name = var.pve_node_name
  on_boot   = true

  clone {
    vm_id = data.proxmox_virtual_environment_vm.k3s-ubuntu-template.vm_id
  }

  agent {
    # Enable QEMU Guest Agent
    enabled = true
  }

  initialization {
    dns {
      domain  = var.k3s_vm_dns.domain
      servers = var.k3s_vm_dns.servers
    }
    ip_config {
      ipv4 {
        address = "192.168.0.201/24"
        gateway = "192.168.0.1"
      }
    }
    user_data_file_id = proxmox_virtual_environment_file.cloud-init-k3s-cp-01.id
    user_account {
      username = var.k3s_vm_user
      password = "$6$xyz$sXrWZQsFxM4buWr1rE0diQEV3ZB4YoHqHHwZYqe9B1R6j56XSheqA4duoR4OBomyBbs0.HBZsFCBU8JfUlc3z1"
    }
  }
}
