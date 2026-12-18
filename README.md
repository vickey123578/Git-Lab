# Git-Lab

![CI](https://github.com/vickey123578/Git-Lab/actions/workflows/ci.yml/badge.svg)

Hands-on DevOps lab. Project 1 is one story: monitor a server, back it up, and deploy it all with Ansible.


## Project 1: Server health monitor

- [server-health-monitor](server-health-monitor/): modular Bash monitor (CPU, memory, disk, network, services, SSH security). Sends an email when status changes. Runs every 5 minutes with a systemd timer.   
- [linux/backup-tool](linux/backup-tool/): Bash backup, keeps the last 7, cron at 2 AM.
- [ansible](ansible/): playbook that deploys the monitor to /opt. Idempotent (changed=0).
