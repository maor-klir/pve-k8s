# resource "proxmox_virtual_environment_vm" "k3s_ubuntu_template" {
#   name        = "k3s-ubuntu-template"
#   description = "Ubuntu 24.04 LTS template for deploying K3s VMs"
#   tags        = ["terraform", "ubuntu", "k3s"]
#   node_name   = var.pve_node_name[0]
#   vm_id       = "9001"

#   template      = true
#   started       = false
#   machine       = "q35"
#   scsi_hardware = "virtio-scsi-single"
#   bios          = "ovmf"

#   # https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/virtual_environment_vm#qemu-guest-agent
#   agent {
#     enabled = false
#   }

#   cpu {
#     cores = 2
#     type  = "host"
#   }

#   memory {
#     dedicated = 8192
#   }

#   operating_system {
#     type = "l26"
#   }

#   network_device {
#     bridge = "vmbr0"
#   }

#   efi_disk {
#     type              = "4m"
#     pre_enrolled_keys = true
#   }

#   disk {
#     datastore_id = "local-lvm"
#     file_id      = "local:import/noble-server-cloudimg-amd64.qcow2"
#     interface    = "scsi0"
#     iothread     = true
#     cache        = "writeback"
#     discard      = "on"
#     ssd          = true
#     size         = 32
#   }

#   initialization {}
# }
