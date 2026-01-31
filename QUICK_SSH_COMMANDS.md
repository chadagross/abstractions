# Quick SSH Commands for ClawdBot Installation

## Quick Start (Copy-Paste Ready)

### 1. SSH into your server
```bash
ssh user@your-server-ip
```

### 2. One-line installation (recommended)
```bash
curl -fsSL https://clawd.bot/install.sh | bash && exec bash && clawdbot setup --wizard
```

### 3. Alternative: Manual installation
```bash
# Install Node.js 22+ (choose based on your OS)

# Amazon Linux 2023
curl -fsSL https://rpm.nodesource.com/setup_22.x | sudo bash - && sudo dnf install -y nodejs

# Ubuntu/Debian
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo bash - && sudo apt-get install -y nodejs

# CentOS/RHEL/Fedora
curl -fsSL https://rpm.nodesource.com/setup_22.x | sudo bash - && sudo yum install -y nodejs

# Install ClawdBot
curl -fsSL https://clawd.bot/install.sh | bash
exec bash

# Run setup
clawdbot setup --wizard
```

## Common SSH Connection Methods

### Using password authentication:
```bash
ssh username@server-ip
```

### Using SSH key:
```bash
ssh -i /path/to/private-key.pem username@server-ip
```

### Using custom port:
```bash
ssh -p 2222 username@server-ip
```

### Using SSH config file:
Add to `~/.ssh/config`:
```
Host myserver
    HostName server-ip-or-domain
    User username
    Port 22
    IdentityFile ~/.ssh/id_rsa
```

Then connect with:
```bash
ssh myserver
```

## Transfer Installation Script to Server

### Using SCP:
```bash
scp install_clawdbot.sh user@server-ip:/tmp/
```

### Using SCP with custom key:
```bash
scp -i /path/to/key.pem install_clawdbot.sh user@server-ip:/tmp/
```

### Then SSH and run:
```bash
ssh user@server-ip
cd /tmp
chmod +x install_clawdbot.sh
./install_clawdbot.sh
```

## Remote Execution (No file transfer needed)

### Execute local script on remote server:
```bash
ssh user@server-ip 'bash -s' < install_clawdbot.sh
```

### Execute commands directly:
```bash
ssh user@server-ip 'curl -fsSL https://clawd.bot/install.sh | bash'
```

## Post-Installation Commands

### Start ClawdBot gateway:
```bash
ssh user@server-ip 'clawdbot gateway --bind lan --port 18789 &'
```

### Create SSH tunnel for dashboard access:
```bash
ssh -L 18789:127.0.0.1:18789 user@server-ip
```
Then open: http://127.0.0.1:18789

### Check ClawdBot status:
```bash
ssh user@server-ip 'clawdbot doctor'
```

## Common Server Providers

### AWS EC2:
```bash
ssh -i "your-key.pem" ec2-user@ec2-xx-xx-xx-xx.compute.amazonaws.com
```

### DigitalOcean:
```bash
ssh root@your-droplet-ip
```

### Google Cloud:
```bash
gcloud compute ssh instance-name
```

### Azure:
```bash
ssh azureuser@your-vm-ip
```

### Linode:
```bash
ssh root@your-linode-ip
```

## Troubleshooting SSH Connection

### Permission denied (publickey):
```bash
# Check if SSH key is added to agent
ssh-add -l

# Add your key
ssh-add ~/.ssh/id_rsa

# Or specify key explicitly
ssh -i ~/.ssh/id_rsa user@server-ip
```

### Connection timeout:
```bash
# Check if server is reachable
ping server-ip

# Try with verbose output
ssh -v user@server-ip
```

### Host key verification failed:
```bash
# Remove old host key
ssh-keygen -R server-ip

# Or connect with strict checking disabled (not recommended for production)
ssh -o StrictHostKeyChecking=no user@server-ip
```

## Security Notes

⚠️ **Important Security Reminders:**

1. Never share your private SSH keys
2. Use SSH keys instead of passwords when possible
3. Disable root login after creating a regular user
4. Use strong passwords or key passphrases
5. Keep your SSH keys secure (chmod 600 ~/.ssh/id_rsa)
6. Enable firewall after installation
7. Consider using Tailscale for secure remote access

## Example: Complete Installation Flow

```bash
# 1. Connect to server
ssh user@your-server-ip

# 2. Update system (optional but recommended)
sudo apt update && sudo apt upgrade -y  # Ubuntu/Debian
# OR
sudo dnf update -y  # Amazon Linux 2023

# 3. Install ClawdBot
curl -fsSL https://clawd.bot/install.sh | bash

# 4. Reload shell
exec bash

# 5. Run setup wizard
clawdbot setup --wizard

# 6. Start gateway
clawdbot gateway --bind lan --port 18789

# 7. In a new terminal on your local machine, create SSH tunnel
ssh -L 18789:127.0.0.1:18789 user@your-server-ip

# 8. Open browser to http://127.0.0.1:18789
```

---

**Need Help?**
- Run `clawdbot doctor` for diagnostics
- Check logs with `clawdbot logs`
- Visit https://docs.clawd.bot/install
