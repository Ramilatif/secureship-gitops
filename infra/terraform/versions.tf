terraform {
  required_version = ">= 1.15"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.101"
    }
  }
}

# Endpoint, token et INSECURE viennent des variables d'environnement
# (fichier ~/.config/secureship/proxmox.env) : aucun secret dans le code.
provider "proxmox" {}
