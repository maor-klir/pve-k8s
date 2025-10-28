resource "proxmox_virtual_environment_vm" "talos_template" {
  name        = "talos-template"
  description = "Managed by Terraform"
  tags        = ["terraform", "talos"]
  node_name   = var.pve_node_name
  vm_id       = "9001"

  template      = true
  started       = false
  machine       = "q35"
  scsi_hardware = "virtio-scsi-single"

  agent {
    enabled = false
  }

  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 8192
  }

  operating_system {
    type = "l26"
  }

  network_device {
    bridge = "vmbr0"
  }

  disk {
    datastore_id = "local-lvm"
    file_id      = "local-lvm:iso/talos-nocloud.qcow2"
    interface    = "scsi0"
    iothread     = true
    cache        = "writeback"
    discard      = "on"
    ssd          = true
    size         = 32
  }

  initialization {
    dns {
      servers = ["1.1.1.1"]
    }
    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }

  depends_on = [
    data.local_sensitive_file.private_ssh_key
  ]
}
