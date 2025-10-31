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
    file_id      = "local:import/talos-nocloud.qcow2"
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

}

resource "proxmox_virtual_environment_vm" "ubuntu_template" {
  name        = "ubuntu-template"
  description = "Managed by Terraform"
  tags        = ["terraform", "ubuntu"]
  node_name   = var.pve_node_name
  vm_id       = "9003"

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

  # "local:import/noble-server-cloudimg-amd64.qcow2"
  disk {
    datastore_id = "local-lvm"
    import_from  = proxmox_virtual_environment_download_file.noble-server-cloudimg-amd64.id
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

}

resource "proxmox_virtual_environment_download_file" "noble-server-cloudimg-amd64" {
  content_type       = "import"
  datastore_id       = "local"
  file_name          = "noble-server-cloudimg-amd64.qcow2"
  node_name          = var.pve_node_name
  url                = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
  overwrite          = true
  checksum           = "85743244cc8f2f47384480c81dbb677585d20ed693127667dbfb116f1682f793"
  checksum_algorithm = "sha256"
}
