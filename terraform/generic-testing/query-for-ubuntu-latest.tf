resource "proxmox_virtual_environment_download_file" "latest_noble_qcow2_img" {
  content_type       = "import"
  datastore_id       = "local"
  node_name          = var.pve_node_name[0]
  url                = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
  file_name          = "latest-noble-server-cloudimg-amd64.qcow2"
  checksum           = local.noble_amd64_checksum
  checksum_algorithm = "sha256"
  overwrite          = false
}

resource "proxmox_virtual_environment_vm" "ubuntu_latest_cloud_image" {

  name        = "ubuntu-latest-cloud-image"
  description = "Testing Ubuntu fetching latest cloud image"
  node_name   = var.pve_node_name[0]
  vm_id       = "9001"
  on_boot     = true

  started       = true
  machine       = "q35"
  scsi_hardware = "virtio-scsi-single"
  bios          = "ovmf"

  agent {
    enabled = true
    timeout = "3m" # Reduce from default 15m
  }

  cpu {
    cores = "2"
    type  = "host"
  }

  memory {
    dedicated = "2048"
  }

  operating_system {
    type = "l26"
  }

  network_device {
    bridge = "vmbr0"
  }

  efi_disk {
    type              = "4m"
    pre_enrolled_keys = true
  }

  disk {
    datastore_id = "local-lvm"
    import_from  = proxmox_virtual_environment_download_file.latest_noble_qcow2_img.id
    interface    = "scsi0"
    iothread     = true
    cache        = "writeback"
    discard      = "on"
    ssd          = true
    size         = 32 # Size in GiB (Proxmox disk size is specified in GiB)
  }

  initialization {
    dns {
      domain  = var.k3s_vm_dns.domain
      servers = var.k3s_vm_dns.servers
    }
    ip_config {
      ipv4 {
        address = "192.168.0.20/24"
        gateway = var.gateway
      }
    }
    user_account {
      keys = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFjCAZW/+CbNS8hvCxVaqj+6NFSSaAsdwqzzPB+Q4NTu PVE - K3s"]
    }
  }
}
