resource "unifi_network" "default" {
  name              = "Default"
  purpose           = "corporate"
  subnet            = "192.168.1.1/24"
  domain_name       = "localdomain"
  firewall_zone_id  = data.unifi_firewall_zone.internal.id
  auto_scale        = true
  enabled           = true
  internet_access   = true
  multicast_dns     = true
  igmp_snooping     = false
  network_isolation = false

  dhcp_server = {
    enabled = true
    start   = "192.168.1.6"
    stop    = "192.168.1.254"
  }
}

resource "unifi_network" "wifi_network" {
  name              = "wifi network"
  purpose           = "corporate"
  vlan              = 5
  subnet            = "192.168.0.1/24"
  firewall_zone_id  = data.unifi_firewall_zone.internal.id
  auto_scale        = true
  enabled           = true
  internet_access   = true
  multicast_dns     = false
  igmp_snooping     = false
  network_isolation = false

  dhcp_guarding = {
    enabled = true
    servers = ["192.168.0.1"]
  }

  dhcp_server = {
    enabled           = true
    start             = "192.168.0.6"
    stop              = "192.168.0.254"
    leasetime         = "24h0m0s"
    conflict_checking = true
    dns = {
      enabled = true
      servers = [local.dns_server_ip, "1.1.1.2"]
    }
  }
}

resource "unifi_network" "lab_network" {
  name              = "Lab network"
  purpose           = "corporate"
  vlan              = 10
  subnet            = "10.0.0.1/24"
  firewall_zone_id  = data.unifi_firewall_zone.internal.id
  auto_scale        = true
  enabled           = true
  internet_access   = true
  multicast_dns     = false
  igmp_snooping     = false
  network_isolation = false
}

resource "unifi_network" "iot" {
  name              = "IoT"
  purpose           = "corporate"
  vlan              = 30
  subnet            = "10.10.30.1/24"
  auto_scale        = false
  enabled           = true
  internet_access   = true
  multicast_dns     = true
  igmp_snooping     = false
  network_isolation = false

  # firewall_zone_id is omitted here to avoid a dependency cycle with
  # unifi_firewall_zone.iot, which assigns this network via network_ids.

  dhcp_guarding = {
    enabled = true
    servers = ["10.10.30.1"]
  }

  dhcp_server = {
    enabled           = true
    start             = "10.10.30.6"
    stop              = "10.10.30.254"
    leasetime         = "24h0m0s"
    conflict_checking = true
    dns = {
      enabled = true
      servers = [local.dns_server_ip]
    }
  }

  ipv6 = {
    interface_type            = "static"
    static_subnet             = "fdf0:247f:9fb5::1/64"
    client_address_assignment = "slaac"
    ra = {
      enabled            = true
      preferred_lifetime = "4h0m0s"
      priority           = "high"
    }
  }
}
