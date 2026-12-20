terraform {
  required_providers {
    proxmox = {
      source = "bpg/proxmox"
    }
  }
}

resource "proxmox_virtual_environment_vm" "qemu" {
  node_name     = var.node_name
  vm_id         = var.vm_id
  name          = var.name
  tags          = var.tags
  on_boot       = var.on_boot
  scsi_hardware = "virtio-scsi-single"

  clone {
    vm_id = 400
    full  = true
  }

  cpu {
    cores = var.cpus
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = var.memory_mb
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = var.disk_size_gb
    iothread     = true
  }

  operating_system {
    type = var.os_type
  }

  agent {
    enabled = true
  }

  initialization {
    ip_config {
      ipv4 {
        address = var.ipv4_address
        gateway = var.ipv4_gateway
      }
    }

    dns {
      domain  = "1.1.1.1"
      servers = ["1.1.1.1"]
    }

    user_account {
      keys = var.ssh_public_keys
    }
  }

  lifecycle {
    ignore_changes = [
      clone
    ]
  }
}
