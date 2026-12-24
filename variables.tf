variable "proxmox_node" {
  description = "Target Proxmox node"
  type        = string
  default     = "server4"

}

variable "gateway" {
  description = "Defalult network gateway"
  type        = string
  default     = "192.168.110.1"
}

variable "ssh_public_key" {
  description = "SSH public key for Kubernetes node"
  type        = string
}

variable "node" {
  description = "Kubernetes virtual machine configurationue"

  type = map(object({
    ip     = string
    cores  = number
    memory = number
    disk   = number

  }))

  default = {
    k8s-control-01 = {
      ip     = "192.168.110.220/24"
      cores  = 4
      memory = 8192
      disk   = 60
    }

    k8s-worker-01 = {
      ip     = "192.168.110.221/24"
      cores  = 8
      memory = 16384
      disk   = 120
    }
  }
}
