#!/bin/bash
echo "=== Running Terraform demo ==="
cd terraform/powerflex_volume
terraform init
terraform plan -var="pfm_host=10.0.0.10" -var="pfm_user=admin" -var="pfm_pass=CHANGEME" -var="storage_pool_id=pool-1" -var="volume_name=tf-demo-vol" -var="volume_size_gb=5"
echo "Apply skipped for demo safety."
