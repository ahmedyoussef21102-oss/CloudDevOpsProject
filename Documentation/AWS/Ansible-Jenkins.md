# Ansible Jenkins Configuration

## Purpose
Ansible configures the Jenkins EC2 server after provisioning.

## Architecture
- Terraform provisions the Jenkins EC2 instance.
- EC2 user data installs the initial Jenkins and Docker packages.
- Ansible manages package state, services, and Jenkins Docker group membership.

## Files
- `Ansible/ansible.cfg`: Ansible configuration.
- `Ansible/inventory/hosts.ini.example`: Example Jenkins inventory.
- `Ansible/playbooks/configure-jenkins.yml`: Main playbook.
- `Ansible/roles/jenkins/defaults/main.yml`: Default variables.
- `Ansible/roles/jenkins/tasks/main.yml`: Configuration tasks.
- `Ansible/roles/jenkins/handlers/main.yml`: Jenkins restart handler.

## Requirements
- Ansible installed on the control machine.
- A provisioned Amazon Linux 2023 Jenkins EC2 instance.
- SSH connectivity and a valid EC2 SSH key.
- Ansible user with sudo privileges.
- Jenkins repository configured on the target server.

## Configure inventory
Copy the example inventory:

`cp Ansible/inventory/hosts.ini.example Ansible/inventory/hosts.ini`

Replace the placeholder IP with the actual Jenkins EC2 public IP.

## Run
From the project root:

`ANSIBLE_CONFIG=Ansible/ansible.cfg ansible-playbook Ansible/playbooks/configure-jenkins.yml`

## Validation
Syntax validation can run without connecting to AWS:

`ANSIBLE_CONFIG=Ansible/ansible.cfg ansible-playbook -i Ansible/inventory/hosts.ini.example Ansible/playbooks/configure-jenkins.yml --syntax-check`

## Deployment status
The playbook is prepared and locally syntax-checked.
It has not been executed against an EC2 instance.
AWS deployment remains subject to Organization SCP permissions and cost review.
