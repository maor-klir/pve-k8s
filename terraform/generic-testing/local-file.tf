data "local_sensitive_file" "private_ssh_key" {
  filename = "/home/ubuntu/.ssh/terraform-user-on-proxmox"
}
