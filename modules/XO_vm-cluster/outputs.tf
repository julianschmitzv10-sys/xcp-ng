output "node_count" {
  value = length(xenorchestra_vm.nodes)
}

output "ipv4_entrypoints" {
  value = [
    for node in xenorchestra_vm.nodes :
    node.network[0].ipv4_addresses[0]
  ]
}

output "nodes" {
  value = [
    for node in xenorchestra_vm.nodes : {
        name = node.name_label
        ipv4 = node.network[0].ipv4_addresses[0]
    }    
  ]
}