terraform {
  required_version = ">= 1.10.0"
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.85.1"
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
    agent = false
  }
}
