resource "zvirt_vm" "vm1" {
  name             = "yar-ubuntu-01"
  cluster_id       = data.zvirt_cluster.default_cluster.id
  template_id      = "00000000-0000-0000-0000-000000000000"
  power_state      = "up"
  clone            = true
  cpu_sockets      = 1
  cpu_cores        = 2
  cpu_threads      = 1
  memory           = 1024 * 1024 * 1024 * 8
  reboot_protected = false

  initialization = {
    nic_configuration = [{
      name               = "enp1s0"
      on_boot            = true
      boot_protocol_dhcp = false
      ip_address         = "172.16.33.231"
      netmask            = "255.255.255.0"
      gateway            = "172.16.33.1"
      version            = "v4"
    }]
    dns_servers = ["172.16.33.250"]
  }

}

resource "zvirt_disk" "vm1_disk" {
  alias             = "yar-ubuntu-01_Disk1"
  storage_domain_id = data.zvirt_storage_domain.vm_store_01.id
  size              = 30 * 1024 * 1024 * 1024
}
