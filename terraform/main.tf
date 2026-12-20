locals {
  ssh_public_keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOrVe1Hf+HJ4YSzDrBAjtSDVmMrPbjgdEslA9e7wdEOz famozzy@arisu",
  ]

  k3s_vm_defaults = {
    node_name    = "athena"
    tags         = ["k3s"]
    on_boot      = true
    cpus         = 2
    disk_size_gb = 32
    ipv4_gateway = "10.10.10.1"
  }

  k3s_vms = {
    k3s-master = merge(local.k3s_vm_defaults, {
      vm_id        = 4050
      memory_mb    = 2048
      ipv4_address = "10.10.10.50/24"
    })
    k3s-worker1 = merge(local.k3s_vm_defaults, {
      vm_id        = 4051
      memory_mb    = 3840
      ipv4_address = "10.10.10.51/24"
    })
    k3s-worker2 = merge(local.k3s_vm_defaults, {
      vm_id        = 4052
      memory_mb    = 3840
      ipv4_address = "10.10.10.52/24"
    })
  }
}

module "k3s_nodes" {
  source   = "./modules/proxmox/vm"
  for_each = local.k3s_vms

  node_name = each.value.node_name
  name      = each.key
  vm_id     = each.value.vm_id
  tags      = each.value.tags
  on_boot   = each.value.on_boot

  cpus         = each.value.cpus
  memory_mb    = each.value.memory_mb
  disk_size_gb = each.value.disk_size_gb

  ipv4_address = each.value.ipv4_address
  ipv4_gateway = each.value.ipv4_gateway

  ssh_public_keys = local.ssh_public_keys
}

module "nfs_server" {
  source = "./modules/proxmox/ct"

  name      = "nfs-server"
  node_name = "athena"
  vm_id     = 3020
  tags      = ["nfs", "storage"]
  on_boot   = true

  unprivileged = false
  cpus         = 1
  memory_mb    = 512
  disk_size_gb = 20

  ipv4_address = "10.10.10.20/24"
  ipv4_gateway = "10.10.10.1"

  ssh_public_keys = local.ssh_public_keys

  features = {
    mount   = ["nfs"]
    nesting = true
  }

  mount_points = [{
    path   = "/srv/nfs/data"
    size   = 200
    backup = true
  }]

  device_passthrough = ["/dev/sdb"]
}
