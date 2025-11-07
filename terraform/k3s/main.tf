resource "proxmox_virtual_environment_vm" "k3s-cp-01" {
  name        = "k3s-cp-01"
  description = "K3s control plane node 01"
  tags        = ["k3s", "control-plane"]
  node_name   = var.pve_node_name
  on_boot     = true

  started       = true
  machine       = "q35"
  scsi_hardware = "virtio-scsi-single"
  bios          = "ovmf"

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
  }
}
