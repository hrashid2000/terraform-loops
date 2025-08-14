bucket_name = "imadeabucketjusttotest"

vm_config = {
  "amazon_vm" = {
    name         = "debian-vm"
    image        = "debian-cloud/debian-12"
    disk_size = 20
  }

  "ubuntu_vm" = {
    name         = "ubuntu-vm"
    image        = "ubuntu-os-cloud/ubuntu-2204-jammy-v20250805"
    disk_size = 10
  }
}
