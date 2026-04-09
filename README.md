Ansible Fleet Configuration

## Scenario
Company has a fleet of ~50 Ubuntu 22.04 build workers. Currently they are configured manually. You need to convert the config to Ansible so new workers can be provisioned reproducibly.

## Your Task
Write an Ansible project that configures a build worker node from a vanilla Ubuntu 22.04 install to a "ready to build" state.

## Requirements
A build worker must:
1. Have a `builder` user with sudo access and an SSH key from an Ansible var
2. Have the following packages: `git`, `build-essential`, `python3-pip`, `docker.io`, `jq`, `unzip`
3. Have Docker running, `builder` in the `docker` group
4. Have a 20 GB swap file at `/swapfile` if not already present
5. Have SSH hardened: no root login, no password auth, custom port 2222
6. Have a systemd timer that runs `/usr/local/bin/cleanup-workspaces.sh` daily at 03:15
7. Have `unattended-upgrades` enabled with auto-reboot at 04:00
8. Join a monitoring stack by installing `node_exporter` as a systemd service on :9100
9. Have `/etc/motd` populated with host, environment, and role

## Deliverables
```
ansible-fleet/
├── ansible.cfg
├── inventory/
│   ├── prod.ini
│   └── staging.ini
├── group_vars/
├── host_vars/
├── roles/
│   ├── base/
│   ├── docker/
│   ├── ssh-hardening/
│   ├── monitoring/
│   └── cleanup/
├── site.yml
├── test.yml
└── README.md
```