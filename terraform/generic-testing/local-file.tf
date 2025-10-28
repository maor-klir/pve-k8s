resource "local_file" "private_ssh_key" {
  # Replace literal '\n' with actual newline character
  content         = replace(var.proxmox_ssh_key_content, "\\n", "\n")
  filename        = "/tmp/proxmox_ssh_id_rsa_deploy"
  file_permission = "0600"
}
