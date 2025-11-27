# Proxmox VE K3s VM configuration variables
k3s_vm_dns = {
  domain  = ".local"
  servers = ["1.1.1.1", "8.8.8.8"]
}

k3s_vm_user = "k3s"

# Azure - HCP Terraform integration input variables
hcpt_organization_name = "maor"
azure_subscription_id  = "7a07eeec-fee1-4167-a709-209e4f54f334"
