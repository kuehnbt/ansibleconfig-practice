#!/bin/bash
# Run this ONCE inside the controller container after first boot.
# It copies the controller's SSH key to both workers so Ansible
# can connect without a password going forward.

for host in worker-1 worker-2; do
  echo "Copying SSH key to $host..."
  sshpass -p ansible ssh-copy-id -o StrictHostKeyChecking=no ansible@$host
done

echo "Testing connections..."
ansible all -i /ansible/inventory/lab.ini -m ping
