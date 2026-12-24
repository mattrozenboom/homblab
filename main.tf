resource "proxmox_virtual_environment_download_file" "ubuntu" {
  content_type = "import"
  datastore_id = "local"
  node_name    = var.proxmox_node

  url       = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
  file_name = "noble-server-cloudimg-amd64.qcow2"

  overwrite           = false
  overwrite_unmanaged = false
}


resource "proxmox_virtual_environment_vm" "k8s" {
   description = "Kubernetes node managed by Terraform"
  tags        = ["terraform", "kubernetes"]

  started         = true
  on_boot         = true
  stop_on_destroy = true

  for_each = var.nodes

  name      = each.key
  node_name = var.proxmox_node

  cpu {
    cores = each.value.cores
    type  = "host"
  }


  memory {
    dedicated = each.value.memory
  }

  disk {
    datastore_id = "local-lvm"
    import_from  = proxmox_virtual_environment_download_file.ubuntu.id
    interface    = "virtio0"
    size         = each.value.disk
    discard      = "on"
  }
 
  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }
  initialization {
    datastore_id = "local-lvm"

    ip_config {
      ipv4 {
        address = each.value.ip
        gateway = var.gateway
      }
    }

    user_account {
      username = "ubuntu"
      keys     = [var.ssh_public_key]
    }
  
  }
  agent {
    enabled = false
  }
}