resource "unifi_client" "master_2" {
  name                   = "master 2"
  mac                    = "78:2b:46:c7:fd:a3"
  fixed_ip               = "192.168.0.200"
  fixed_ip_network_id    = unifi_network.wifi_network.id
  note                   = "Kubernetes node on Wi-Fi"
  allow_existing         = true
  skip_forget_on_destroy = true
}
