# data "proxmox_virtual_environment_vm" "ubuntu-cloud-image" {
#   node_name = "pve-01"
#   vm_id     = 9000
#   template  = true
# }

data "http" "noble_sha256sums" {
  url = "https://cloud-images.ubuntu.com/noble/current/SHA256SUMS"
}

locals {
  noble_amd64_checksum = regex("([a-f0-9]{64}) \\*noble-server-cloudimg-amd64\\.img", data.http.noble_sha256sums.response_body)[0]
}
