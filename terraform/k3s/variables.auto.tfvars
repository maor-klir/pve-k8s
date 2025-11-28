# Proxmox VE K3s VM configuration variables
k3s_vm_dns = {
  domain  = ".local"
  servers = ["1.1.1.1", "8.8.8.8"]
}

k3s_vm_user = "k3s"

# Azure - HCP Terraform integration input variables
azure_subscription_id = "f434d9a5-438f-413f-bba0-243d0fbad167"
hcpt_workspace_name   = "pve-k3s"

# Azure workload identity variables
oidc_rg                = "oidc-issuer"
oidc_location          = "West Europe"
oidc_storage_account   = "oidcissuerf9bcb96c"
oidc_storage_container = "$web"
