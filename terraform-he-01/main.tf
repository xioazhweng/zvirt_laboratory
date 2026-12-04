


resource "zvirt_vm" "yar-ubuntu-01" {
  name        = "yar-ubuntu-01"
  cluster_id  = data.zvirt_cluster.default_cluster.id
  template_id = "00000000-0000-0000-0000-000000000000"
  power_state = "up"
  clone       = "true"
  os_type     = "ubuntu_25_04"
  nic = {
    "nic1" = {
      interface       = "virtio"
      vnic_profile_id = data.zvirt_vnic_profile.ls-demo-vnic.id
      sdn_port = {
        fixed_ip = {
          subnet_id  = resource.zvirt_subnet.ls-demo.id
          ip_address = "172.16.44.101"
        }
      }
    },
  }
}


resource "zvirt_vm" "yar-ubuntu-02" {
  name             = "yar-ubuntu-02"
  cluster_id       = data.zvirt_cluster.default_cluster.id
  template_id      = "00000000-0000-0000-0000-000000000000"
  power_state      = "up"
  clone            = "true"
  os_type          = "ubuntu_25_04"
  reboot_protected = false
  nic = {
    "nic1" = {
      interface       = "virtio"
      vnic_profile_id = data.zvirt_vnic_profile.ls-demo-vnic.id
      sdn_port = {
        fixed_ip = {
          subnet_id  = resource.zvirt_subnet.ls-demo.id
          ip_address = "172.16.44.102"
        }
      }
    },
  }
}

resource "zvirt_vm" "yar-dr-01" {
  name        = "yar-dr-01"
  cluster_id  = data.zvirt_cluster.default_cluster.id
  template_id = "00000000-0000-0000-0000-000000000000"
  power_state = "up"
  clone       = "true"

  initialization = {
    active_directory_ou = ""
    authorized_ssh_keys = []
    custom_script       = ""
    dns_search          = ""
    dns_servers = [
      "172.16.33.250",
    ]
    domain   = ""
    hostname = "yar-dr-01"
    nic_configuration = [
      {
        boot_protocol_dhcp = false
        gateway            = "172.16.33.1"
        ip_address         = "172.16.33.207"
        name               = "enp1s0"
        netmask            = "255.255.255.0"
        on_boot            = true
        version            = "v4"
      },
    ]
    org_name = ""
    username = "root"
  }

  nic = {
    "nic1" = {
      interface       = "virtio"
      vnic_profile_id = "0000000a-000a-000a-000a-000000000398"
    },
  }
}


resource "zvirt_subnet" "labnet-demo" {
  name            = "labnet-demo"
  cidr            = "172.16.33.0/24"
  network_id      = data.zvirt_external_network.labnet-network.id
  gateway_ip      = "172.16.33.1"
  dns_nameservers = ["172.16.33.250"]
}
resource "zvirt_subnet" "ls-demo" {
  name       = "ls-demo"
  cidr       = "172.16.44.0/24"
  network_id = data.zvirt_logical_network.ls-demo-network.id
  gateway_ip = "172.16.44.1"
  //dns_nameservers = [""]
}

resource "zvirt_router" "pretty_router" {
  name = "PrettyRouter"
  gateway = {
    external_fixed_ips = {
      ip_address = "172.16.33.48"
      subnet_id  = resource.zvirt_subnet.labnet-demo.id
    }
    gateway_chassis = [
      {
        chassis_name = "yar-zvirtnode-03.yalexroz.local"
        priority     = 0
      },
    ]
    network_id = data.zvirt_external_network.labnet-network.id
  }
}
