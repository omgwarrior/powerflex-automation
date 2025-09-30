variable "pfm_host" { type = string }
variable "pfm_user" { type = string }
variable "pfm_pass" { type = string, sensitive = true }
variable "storage_pool_id" { type = string }
variable "volume_name" { type = string }
variable "volume_size_gb" { type = number }
