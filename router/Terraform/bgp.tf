resource "unifi_bgp" "cilium" {
  description      = "Cilium Kubernetes BGP"
  enabled          = true
  upload_file_name = "frr.conf"

  config = <<-EOF
    frr defaults traditional
    !
    router bgp 65000
     bgp router-id 10.0.0.1
     no bgp ebgp-requires-policy
     bgp graceful-restart
     neighbor CILIUM peer-group
     neighbor CILIUM remote-as 65001
     neighbor CILIUM timers 3 9
     bgp listen range 10.0.0.0/24 peer-group CILIUM
     !
     address-family ipv4 unicast
      neighbor CILIUM activate
      neighbor CILIUM soft-reconfiguration inbound
      neighbor CILIUM route-map CILIUM-IN in
      neighbor CILIUM route-map CILIUM-OUT out
      maximum-paths 4
     exit-address-family
    !
    ip prefix-list CILIUM-VIPS seq 5 permit 10.200.0.0/24 le 32
    !
    route-map CILIUM-IN permit 10
     match ip address prefix-list CILIUM-VIPS
    !
    route-map CILIUM-OUT deny 10
    !
    line vty
    !
  EOF
}
