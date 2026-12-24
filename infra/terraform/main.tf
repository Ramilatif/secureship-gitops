resource "proxmox_virtual_environment_vm" "vm" {
  for_each = var.vms

  name      = each.key
  node_name = var.node_name
  vm_id     = each.value.vm_id
  on_boot   = each.value.on_boot
  started   = each.value.started
  tags      = ["secureship", "terraform"]

  clone {
    vm_id = var.template_id
    full  = true
  }

  # L'image cloud Ubuntu ne contient pas qemu-guest-agent : Ansible l'installera,
  # puis on passera enabled à true.
  agent {
    enabled = false
  }

  cpu {
    cores = each.value.cores
    type  = "host"
  }

  memory {
    dedicated = each.value.memory
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = each.value.disk_gb
    discard      = "on"
    iothread     = true
  }

  network_device {
    bridge = "vmbr0"
  }

  operating_system {
    type = "l26"
  }

  serial_device {}

  initialization {
    datastore_id = "local-lvm"

    ip_config {
      ipv4 {
        address = "${each.value.ip}/24"
        gateway = var.gateway
      }
    }

    dns {
      servers = [var.gateway]
    }

    user_account {
      username = var.admin_user
      keys     = var.ssh_public_keys
    }
  }

  # On allume et éteint la forge à la main : sans ceci, Terraform verrait
  # une VM éteinte comme une "dérive" et voudrait la rallumer à chaque plan.
  lifecycle {
    ignore_changes = [started]
  }
}
