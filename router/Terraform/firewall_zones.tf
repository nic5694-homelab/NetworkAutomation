# Built-in UniFi firewall zones (read-only references)
data "unifi_firewall_zone" "internal" {
  name = "Internal"
}

data "unifi_firewall_zone" "external" {
  name = "External"
}

data "unifi_firewall_zone" "gateway" {
  name = "Gateway"
}

# Custom firewall zones
resource "unifi_firewall_zone" "iot" {
  name        = "IoT"
  network_ids = [unifi_network.iot.id]
}
