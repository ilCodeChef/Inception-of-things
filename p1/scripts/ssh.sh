
#!/bin/bash
set -euo pipefail

SSH_DIR="/home/vagrant/.ssh"

install -d -m 700 -o vagrant -g vagrant "$SSH_DIR"
install -m 600 -o vagrant -g vagrant /tmp/ssh-private-key "$SSH_DIR/id_ed25519"

cat /tmp/ssh-own.pub /tmp/ssh-peer.pub | sort -u > "$SSH_DIR/authorized_keys"
chown vagrant:vagrant "$SSH_DIR/authorized_keys"
chmod 600 "$SSH_DIR/authorized_keys"

cat > "$SSH_DIR/config" <<'EOF'
Host 192.168.56.*
    User vagrant
    IdentityFile /home/vagrant/.ssh/id_ed25519
    IdentitiesOnly yes
    StrictHostKeyChecking accept-new
EOF

chown vagrant:vagrant "$SSH_DIR/config"
chmod 600 "$SSH_DIR/config"

rm -f /tmp/ssh-private-key /tmp/ssh-own.pub /tmp/ssh-peer.pub
