
data "zvirt_datacenter" "datacenter" {
  name = "Default"
}

data "zvirt_cluster" "default_cluster" {
  name = "Default"
}

//
//
data "zvirt_storage_domain" "nfs_backup" {
  name = "NFS_backup"
}
data "zvirt_storage_domain" "vm_store_01" {
  name = "yar-vmdisk-01"
}



data "zvirt_vnic_profile" "ls-demo-vnic" {
  name          = "ls-demo"
  datacenter_id = data.zvirt_datacenter.datacenter.id
}
data "zvirt_vnic_profile" "ovirtmgmt-vnic" {
  name          = "ovirtmgmt"
  datacenter_id = data.zvirt_datacenter.datacenter.id
}
data "zvirt_logical_network" "ls-demo-network" {
  name = "ls-demo"
}
data "zvirt_network" "ovirtmgmt-network" {
  name       = "ovirtmgmt"
  datacenter = "Default"
}

data "zvirt_external_network" "labnet-network" {
  name = "labnet"
}
