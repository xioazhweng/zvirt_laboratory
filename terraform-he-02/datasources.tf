
data "zvirt_datacenter" "datacenter" {
  name = "Default"
}

data "zvirt_cluster" "default_cluster" {
  name = "Default"
}

data "zvirt_storage_domain" "nfs_backup" {
  name = "nfs_backup"
}

data "zvirt_storage_domain" "vm_store_01" {
  name = "yar-vm-store-01"
}

data "zvirt_vnic_profile" "vnic_profile_01" {
  name          = "ovirtmgmt"
  datacenter_id = data.zvirt_datacenter.datacenter.id
}


data "zvirt_network" "ovirtmgmt" {
  name       = "ovirtmgmt"
  datacenter = "Default"
}
