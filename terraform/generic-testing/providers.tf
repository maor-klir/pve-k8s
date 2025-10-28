terraform {
  required_version = ">= 1.10.0"
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.85.1"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5.3"
    }
  }

  cloud {
    organization = "maor"
    workspaces {
      name = "pve-generic-testing"
    }
  }
}

provider "proxmox" {
  # Configuration options
  insecure = true

  ssh {
    agent       = false
    private_key = data.local_sensitive_file.private_ssh_key.content
  }
}
