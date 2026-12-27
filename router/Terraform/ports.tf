locals {
  udm_pro_ports = {
    "3" = {
      name                  = "Port 3"
      native_networkconf_id = unifi_network.lab_network.id
    }
    "5" = {
      name                  = "Port 5"
      native_networkconf_id = unifi_network.lab_network.id
    }
    "6" = {
      name                  = "Port 6"
      native_networkconf_id = unifi_network.lab_network.id
    }
    "7" = {
      name                  = "Port 7"
      native_networkconf_id = unifi_network.lab_network.id
    }
    "8" = {
      name                  = "Port 8"
      native_networkconf_id = unifi_network.wifi_network.id
    }
    "1" = {
      name                  = "Port 1"
      native_networkconf_id = unifi_network.default.id
    }
  }
}

resource "unifi_device_port" "udm_pro" {
  for_each = local.udm_pro_ports

  device_mac            = local.udm_pro_mac
  index                 = tonumber(each.key)
  name                  = each.value.name
  native_networkconf_id = each.value.native_networkconf_id
  forward               = each.value.native_networkconf_id == unifi_network.default.id ? "all" : "customize"
  tagged_vlan_mgmt      = "auto"
  setting_preference    = "auto"
  autoneg               = true
  isolation             = false
}
