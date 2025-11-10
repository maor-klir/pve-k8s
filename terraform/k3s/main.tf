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
    enabled = false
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
    user_account {
      username = var.k3s_vm_user
      password = "$6$xyz$sXrWZQsFxM4buWr1rE0diQEV3ZB4YoHqHHwZYqe9B1R6j56XSheqA4duoR4OBomyBbs0.HBZsFCBU8JfUlc3z1"
      keys     = [var.k3s_public_key]
    }
  }
}

resource "proxmox_virtual_environment_vm" "k3s-worker-01" {
  name        = "k3s-worker-01"
  description = "K3s worker node 01"
  tags        = ["k3s", "worker"]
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
    enabled = false
  }

  initialization {
    dns {
      domain  = var.k3s_vm_dns.domain
      servers = var.k3s_vm_dns.servers
    }
    ip_config {
      ipv4 {
        address = "192.168.0.202/24"
        gateway = "192.168.0.1"
      }
    }
    user_account {
      username = var.k3s_vm_user
      password = "$6$xyz$sXrWZQsFxM4buWr1rE0diQEV3ZB4YoHqHHwZYqe9B1R6j56XSheqA4duoR4OBomyBbs0.HBZsFCBU8JfUlc3z1"
      keys     = [var.k3s_public_key]
    }
  }
}

resource "proxmox_virtual_environment_vm" "k3s-worker-02" {
  name        = "k3s-worker-02"
  description = "K3s worker node 02"
  tags        = ["k3s", "worker"]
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
    enabled = false
  }

  initialization {
    dns {
      domain  = var.k3s_vm_dns.domain
      servers = var.k3s_vm_dns.servers
    }
    ip_config {
      ipv4 {
        address = "192.168.0.203/24"
        gateway = "192.168.0.1"
      }
    }
    user_account {
      username = var.k3s_vm_user
      password = "$6$xyz$sXrWZQsFxM4buWr1rE0diQEV3ZB4YoHqHHwZYqe9B1R6j56XSheqA4duoR4OBomyBbs0.HBZsFCBU8JfUlc3z1"
      keys     = [var.k3s_public_key]
    }
  }
}
