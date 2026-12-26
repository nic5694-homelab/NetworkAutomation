# Router Terraform Configuration

OpenTofu configuration for the UniFi UDM Pro using the `ubiquiti-community/unifi` provider. Manages networks/VLANs, Zone-Based Firewall (ZBF) rules, and static DHCP reservations.

## Layout (`Terraform/`)

- `provider.tf` — UniFi provider configuration (`site = "default"`)
- `variables.tf` — API URL and API key variables
- `locals.tf` — shared local values (`dns_server_ip`)
- `networks.tf` — Default, Wi-Fi (VLAN 5), Lab (VLAN 10), and IoT (VLAN 30) networks
- `ports.tf` — UDM Pro port VLAN assignments (Ports 3, 5–7 Lab; Port 8 Wi-Fi)
- `firewall_zones.tf` — built-in zone lookups (`Internal`, `External`, `Gateway`) and custom `IoT` zone
- `firewall_groups.tf` — port groups for external DNS and UDM Pro management ports
- `firewall_policies.tf` — ZBF policies for IoT segregation and DNS filtering
- `clients.tf` — static DHCP reservations
- `settings.tf` — site settings (country, auto-upgrade/SSH, DPI, mDNS, Teleport)

## Usage

```bash
cd Terraform
cp secrets.auto.tfvars.example secrets.auto.tfvars # set unifi_api_key
tofu init
tofu plan
tofu apply
```
