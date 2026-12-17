# Ansible Deploy: server-health-monitor

An Ansible playbook that deploys the server-health-monitor project and schedules it 
with a systemd timer.



## What it does

- Creates /opt/server-health-monitor
- Copies the code: config, scripts, tests and README
- Creates the runtime folders: logs, reports and backups
- Installs a systemd timer that runs system_health.sh every 5 minutes


## Structure

- inventory/hosts.ini : the servers (group: monitor)
- playbooks/deploy.yml : the deploy playbook



## Requirements

- ansible-core installed
- the server-health-monitor project in /root/Git-Lab



## Usage

Syntax check:

    ansible-playbook -i inventory/hosts.ini playbooks/deploy.yml --syntax-check


Dry run (changes nothing):

    ansible-playbook -i inventory/hosts.ini playbooks/deploy.yml --check


Deploy:

    ansible-playbook -i inventory/hosts.ini playbooks/deploy.yml



## Idempotent

Running the playbook again gives changed=0. Logs and reports are not copied, so the timer's
output never causes a change.
