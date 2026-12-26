resource "unifi_firewall_policy" "allow_internal_to_iot" {
  name                 = "allow all traffic to Iot from internal"
  enabled              = true
  action               = "ALLOW"
  ip_version           = "BOTH"
  protocol             = "all"
  create_allow_respond = true

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = unifi_firewall_zone.iot.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "iot_allow_dns" {
  name                 = "IoT allow dns"
  enabled              = true
  action               = "ALLOW"
  ip_version           = "IPV4"
  protocol             = "tcp_udp"
  create_allow_respond = true

  source = {
    zone_id         = unifi_firewall_zone.iot.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.internal.id
    matching_target    = "IP"
    ips                = [local.dns_server_ip]
    port               = "53"
    port_matching_type = "SPECIFIC"
  }
}

resource "unifi_firewall_policy" "block_hardcoded_external_dns" {
  name                 = "block hardcoded external dns"
  enabled              = true
  action               = "BLOCK"
  ip_version           = "BOTH"
  protocol             = "tcp_udp"
  create_allow_respond = false

  source = {
    zone_id         = unifi_firewall_zone.iot.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.external.id
    matching_target    = "ANY"
    port_group_id      = unifi_firewall_group.lg_hardcoded_external_dns.id
    port_matching_type = "OBJECT"
  }
}

resource "unifi_firewall_policy" "block_access_to_unifi_mgmt_console" {
  name                 = "block access to unify mgmt console"
  enabled              = true
  action               = "BLOCK"
  ip_version           = "BOTH"
  protocol             = "tcp_udp"
  create_allow_respond = false

  source = {
    zone_id         = unifi_firewall_zone.iot.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.gateway.id
    matching_target    = "ANY"
    port_group_id      = unifi_firewall_group.udm_pro_mgmt_ports.id
    port_matching_type = "OBJECT"
  }
}
