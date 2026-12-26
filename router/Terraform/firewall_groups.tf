resource "unifi_firewall_group" "lg_hardcoded_external_dns" {
  name    = "LG hardcoded external DNS "
  type    = "port-group"
  members = ["53", "853"]
}

resource "unifi_firewall_group" "udm_pro_mgmt_ports" {
  name    = "UDM pro mgmt ports"
  type    = "port-group"
  members = ["22", "443", "80"]
}
