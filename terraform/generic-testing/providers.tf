terraform {
  required_version = ">= 1.10.0"
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.89"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
    http = {
      source  = "hashicorp/http"
      version = "~> 3.5"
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
    private_key = base64decode(var.private_ssh_key)
  }
}
