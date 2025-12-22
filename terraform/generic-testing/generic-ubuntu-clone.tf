# resource "proxmox_virtual_environment_vm" "ubuntu_clone" {
#   name      = "ubuntu-clone"
#   vm_id     = "101"
#   node_name = var.pve_node_name

#   clone {
#     vm_id = data.proxmox_virtual_environment_vm.ubuntu-cloud-image.vm_id
#   }

#   agent {
#     # NOTE: The agent is installed and enabled as part of the cloud-init configuration in the template VM, see cloud-config.tf
#     # The working agent is *required* to retrieve the VM IP addresses.
#     # If you are using a different cloud-init configuration, or a different clone source
#     # that does not have the qemu-guest-agent installed, you may need to disable the `agent` below and remove the `vm_ipv4_address` output.
#     # See https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/virtual_environment_vm#qemu-guest-agent for more details.
#     enabled = false
#   }

#   memory {
#     dedicated = 4096
#   }

#   initialization {
#     dns {
#       servers = ["1.1.1.1"]
#     }
#     ip_config {
#       ipv4 {
#         address = "dhcp"
#       }
#     }
#   }
# }

# resource "proxmox_virtual_environment_vm" "ubuntu_clone_2" {
#   name      = "ubuntu-clone-2"
#   node_name = var.pve_node_name
#   vm_id     = "102"

#   clone {
#     vm_id = data.proxmox_virtual_environment_vm.ubuntu-cloud-image.vm_id
#   }

#   agent {
#     # NOTE: The agent is installed and enabled as part of the cloud-init configuration in the template VM, see cloud-config.tf
#     # The working agent is *required* to retrieve the VM IP addresses.
#     # If you are using a different cloud-init configuration, or a different clone source
#     # that does not have the qemu-guest-agent installed, you may need to disable the `agent` below and remove the `vm_ipv4_address` output.
#     # See https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/virtual_environment_vm#qemu-guest-agent for more details.
#     enabled = false
#   }

#   memory {
#     dedicated = 4096
#   }

#   initialization {
#     dns {
#       servers = ["1.1.1.1"]
#     }
#     ip_config {
#       ipv4 {
#         address = "dhcp"
#       }
#     }
#   }
# }
