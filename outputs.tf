output "kubernetes_nodes" {
  description = "Kubernetes node IP addresses"

  value = {
    for name, node in var.nodes :
    name => split("/", node.ip)[0]
  }
}

output "vm_ids" {
  description = "Proxmox virtual machine IDs"

  value = {
    for name, vm in proxmox_virtual_environment_vm.k8s :
    name => vm.vm_id
  }
}