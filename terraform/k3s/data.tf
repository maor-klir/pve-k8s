data "proxmox_virtual_environment_vm" "k3s-ubuntu-template" {
  node_name = var.pve_node_name
  vm_id     = 9001
  template  = true
}
