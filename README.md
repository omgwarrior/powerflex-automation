# powerflex-automation
powerflexx automation
# PowerFlex Automation Repository

This repository contains automation, runbooks, and demo content to support Dell EMC **PowerFlex** deployments, lifecycle management, and customer handoff.  
Prepared for Implementation Specialist interview and customer engagements.

## 📂 Repository Contents

- **Python Scripts**
  - `python/deploy_volume.py` – Create and map volumes
  - `python/create_snapshot.py` – Snapshot management
  - `python/support_bundle.py` – Collect support bundles

- **Ansible**
  - `ansible/roles/powerflex/` – Role for PowerFlex automation
  - `ansible/playbooks/powerflex_create_volume.yml` – Create volume
  - `ansible/playbooks/powerflex_upgrade_pfmanager.yml` – Upgrade orchestration
  - `ansible/requirements.yml` – Role dependencies

- **Terraform**
  - `terraform/powerflex_volume/` – Example module for PowerFlex volume provisioning

- **Demos**
  - `demo_script.sh` – Runs Python demos
  - `demo_ansible.sh` – Runs Ansible playbooks
  - `demo_terraform.sh` – Runs Terraform demo

- **Docs**
  - `PowerFlex_Runbook.pdf` – Customer handoff runbook (deployment, upgrade, troubleshooting)
  - `powerflex-automation_overview.pptx` – Architecture and automation overview deck

## 🚀 Quickstart

### Python Demo
```bash
./demo_script.sh
```

### Ansible Demo
```bash
./demo_ansible.sh
```

### Terraform Demo
```bash
./demo_terraform.sh
```

## 🏗 Architecture Overview

- **PowerFlex Manager (PFM):** Lifecycle management
- **MDM:** Metadata Managers (3–5 nodes for HA)
- **SDS:** Storage Data Servers (compute/storage nodes)
- **SDC:** Storage Data Clients (ESXi, RHEL, OpenShift, etc.)
- **Gateway:** REST API and UI access

## 🤝 Customer Handoff

This repo is designed to be handed off to customers as part of a residency/implementation engagement.  
It provides:
- Deployment runbook (PDF)
- Automation examples (Python, Ansible, Terraform)
- Demo walkthroughs
- Architecture documentation (PPTX)

## 📌 Notes
- Credentials, IPs, and pool IDs are placeholders — replace with customer environment values.
- Terraform module uses a local-exec + Python integration (template, not production-ready).
- Ansible playbooks are built for demonstration and coordination.

---
Author: CloudSwag LLC  
Contact: Alvin Cly  
