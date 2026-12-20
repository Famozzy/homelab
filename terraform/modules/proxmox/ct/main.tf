terraform {
  required_providers {
    proxmox = {
      source = "bpg/proxmox"
    }
  }
}

resource "proxmox_virtual_environment_container" "lxc" {
  node_name     = var.node_name
  vm_id         = var.vm_id
  tags          = var.tags
  start_on_boot = var.on_boot
  unprivileged  = var.unprivileged

  # cpu {
  #   architecture = "amd64"
  #   cores        = var.cpus
  #   limit      = 0
  # }

  console {
    type      = "tty"
    enabled   = true
    tty_count = 2
  }

  memory {
    dedicated = var.memory_mb
    swap      = 512
  }

  disk {
    datastore_id = "local-lvm"
    size         = var.disk_size_gb
  }

  operating_system {
    template_file_id = "local:vztmpl/debian-13-standard_13.6-1_amd64.tar.zst"
    type             = "debian"
  }

  initialization {
    hostname = var.name

    dns {
      domain  = "1.1.1.1"
      servers = ["1.1.1.1"]
    }

    ip_config {
      ipv4 {
        address = var.ipv4_address
        gateway = var.ipv4_gateway
      }
    }

    user_account {
      keys = var.ssh_public_keys
    }
  }

  network_interface {
    name        = "eth0"
    bridge      = "vmbr0"
    firewall    = true
  }

  dynamic "features" {
    for_each = var.features == null ? [] : [var.features]

    content {
      mount   = features.value.mount
      nesting = features.value.nesting
    }
  }

  dynamic "mount_point" {
    for_each = var.mount_points

    content {
      volume = "local-lvm:vm-${var.vm_id}-disk-${mount_point.key + 1}"
      path   = mount_point.value.path
      size   = "${mount_point.value.size}G"
      backup = mount_point.value.backup
    }
  }

  dynamic "device_passthrough" {
    for_each = var.device_passthrough

    content {
      path = device_passthrough.value
    }
  }

  lifecycle {
    ignore_changes = [
      operating_system,
      initialization,
    ]
  }
}
