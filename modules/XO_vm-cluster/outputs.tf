output "node_count" {
  value = length(xenorchestra_vm.nodes)
}

output "ipv4_entrypoints" {
  value = [
    for node in xenorchestra_vm.nodes :
    node.network[0].ipv4_addresses[0]
  ]
}