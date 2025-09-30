#!/bin/bash
echo "=== Running Ansible demo ==="
ansible-playbook ansible/playbooks/powerflex_create_volume.yml
echo "=== Running Ansible upgrade orchestration demo ==="
ansible-playbook ansible/playbooks/powerflex_upgrade_pfmanager.yml
