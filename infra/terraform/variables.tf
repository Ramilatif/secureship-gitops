variable "node_name" {
  type    = string
  default = "pve01"
}

variable "template_id" {
  type        = number
  default     = 9001
  description = "Template cloud-init Ubuntu 24.04 (image vérifiée par SHA256)"
}

variable "gateway" {
  type    = string
  default = "192.168.1.254"
}

variable "admin_user" {
  type    = string
  default = "rami"
}

variable "ssh_public_keys" {
  type        = list(string)
  description = "Une clé publique par poste d'admin"
}

variable "vms" {
  type = map(object({
    vm_id   = number
    ip      = string
    cores   = number
    memory  = number
    disk_gb = number
    on_boot = bool
    started = bool
  }))
  default = {
    forge = { vm_id = 110, ip = "192.168.1.240", cores = 4, memory = 8192, disk_gb = 60, on_boot = false, started = true }
    k3s   = { vm_id = 111, ip = "192.168.1.241", cores = 4, memory = 6144, disk_gb = 40, on_boot = true, started = false }
  }
}
