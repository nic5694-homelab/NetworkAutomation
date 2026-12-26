resource "unifi_setting" "site" {
  country = {
    code = 124 # Canada (ISO 3166-1 numeric)
  }

  mgmt = {
    advanced_feature_enabled = true
    wifiman_enabled          = true

    auto_upgrade = {
      enabled = true
      hour    = 3
    }

    ssh = {
      enabled               = true
      auth_password_enabled = true
    }
  }

  dpi = {
    enabled                = true
    fingerprinting_enabled = true
  }

  mdns = {
    mode        = "all"
    enabled_for = "some"
    enabled_for_network_ids = [
      unifi_network.default.id,
      unifi_network.iot.id,
    ]
  }

  teleport = {
    enabled = true
  }
}
