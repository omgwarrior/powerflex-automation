// Terraform module skeleton for PowerFlex volume management via HTTP provider
// This is a template. Replace with actual provider and API integration.
variable "pfm_host" { type = string }
variable "pfm_user" { type = string }
variable "pfm_pass" { type = string, sensitive = true }
variable "storage_pool_id" { type = string }
variable "volume_name" { type = string }
variable "volume_size_gb" { type = number }

resource "null_resource" "create_volume" {
  provisioner "local-exec" {
    command = <<EOC
python3 - <<PY
import requests, os, json
host = os.environ.get('PFM_HOST', '${var.pfm_host}')
user = os.environ.get('PFM_USER', '${var.pfm_user}')
passwd = os.environ.get('PFM_PASS', '${var.pfm_pass}')
url = f"https://{host}/api/instances/Volume::"
payload = {
  "storagePoolId": "${var.storage_pool_id}",
  "sizeInKb": str(${var.volume_size_gb} * 1024 * 1024),
  "name": "${var.volume_name}"
}
r = requests.post(url, auth=(user, passwd), json=payload, verify=False)
print(r.status_code, r.text)
PY
EOC
  }
}
