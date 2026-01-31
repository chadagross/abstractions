# ClawdBot SSH Installation Guide

This guide provides instructions for installing ClawdBot on a remote server via SSH.

## Prerequisites

- A remote Linux server (Ubuntu, Debian, Amazon Linux 2023, CentOS, RHEL, or Fedora)
- SSH access to the server
- SSH credentials (username, hostname/IP, and either password or SSH key)

## Installation Methods

### Method 1: Automated Installation Script

1. **Copy the installation script to your server:**

```bash
scp install_clawdbot.sh user@your-server-ip:/tmp/
```

2. **SSH into your server:**

```bash
ssh user@your-server-ip
```

3. **Run the installation script:**

```bash
cd /tmp
chmod +x install_clawdbot.sh
./install_clawdbot.sh
```

4. **Follow the on-screen prompts**

### Method 2: One-Line Remote Installation

Execute the installation directly via SSH:

```bash
ssh user@your-server-ip 'bash -s' < install_clawdbot.sh
```

### Method 3: Manual Installation via SSH

1. **SSH into your server:**

```bash
ssh user@your-server-ip
```

2. **Install Node.js 22+ (if not already installed):**

**For Amazon Linux 2023:**
```bash
sudo dnf install -y curl
curl -fsSL https://rpm.nodesource.com/setup_22.x | sudo bash -
sudo dnf install -y nodejs
```

**For Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install -y curl
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo bash -
sudo apt-get install -y nodejs
```

**For CentOS/RHEL/Fedora:**
```bash
sudo yum install -y curl
curl -fsSL https://rpm.nodesource.com/setup_22.x | sudo bash -
sudo yum install -y nodejs
```

3. **Verify Node.js installation:**

```bash
node -v  # Should show v22.x.x or higher
npm -v
```

4. **Install ClawdBot:**

**Option A: Official installer (recommended):**
```bash
curl -fsSL https://clawd.bot/install.sh | bash
exec bash
```

**Option B: NPM installation:**
```bash
npm install -g clawdbot
```

5. **Verify installation:**

```bash
clawdbot --version
clawdbot doctor
```

## Post-Installation Configuration

### 1. Run Setup Wizard

```bash
clawdbot setup --wizard
```

This will guide you through:
- Configuring AI model providers (OpenAI, Anthropic, etc.)
- Setting up API keys
- Basic configuration

### 2. Start the Gateway

```bash
clawdbot gateway --bind lan --port 18789
```

For production use, consider running it as a background service (see below).

### 3. Access the Dashboard

**Local access (on the server):**
```bash
clawdbot dashboard
```

**Remote access via SSH tunnel:**

From your local machine:
```bash
ssh -L 18789:127.0.0.1:18789 user@your-server-ip
```

Then open in your browser: http://127.0.0.1:18789

## Security Best Practices

### 1. Secure SSH Access

Edit SSH configuration:
```bash
sudo nano /etc/ssh/sshd_config
```

Set the following:
```
PasswordAuthentication no
PermitRootLogin no
```

Reload SSH:
```bash
sudo systemctl reload sshd  # Ubuntu/Debian
sudo systemctl reload ssh   # Amazon Linux
```

### 2. Configure Firewall

**For Ubuntu/Debian (UFW):**
```bash
sudo apt install ufw -y
sudo ufw default deny incoming
sudo ufw allow OpenSSH
sudo ufw enable
```

**For Amazon Linux/CentOS/RHEL (firewalld):**
```bash
sudo systemctl start firewalld
sudo systemctl enable firewalld
sudo firewall-cmd --permanent --add-service=ssh
sudo firewall-cmd --reload
```

### 3. Install Tailscale (Recommended for secure remote access)

```bash
curl -fsSL https://tailscale.com/install.sh | sh
sudo tailscale up
```

### 4. Restrict Bot Access

Configure ClawdBot to limit who can message:
```bash
clawdbot configure
```

Set DM policy to "owner-only" in the configuration.

## Running ClawdBot as a Service

### Using systemd (Ubuntu/Debian/Amazon Linux)

1. **Create a systemd service file:**

```bash
sudo nano /etc/systemd/system/clawdbot.service
```

2. **Add the following content:**

```ini
[Unit]
Description=ClawdBot Gateway
After=network.target

[Service]
Type=simple
User=YOUR_USERNAME
WorkingDirectory=/home/YOUR_USERNAME
ExecStart=/usr/bin/clawdbot gateway --bind lan --port 18789
Restart=always
RestartSec=10
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=multi-user.target
```

Replace `YOUR_USERNAME` with your actual username.

3. **Enable and start the service:**

```bash
sudo systemctl daemon-reload
sudo systemctl enable clawdbot
sudo systemctl start clawdbot
```

4. **Check service status:**

```bash
sudo systemctl status clawdbot
```

5. **View logs:**

```bash
sudo journalctl -u clawdbot -f
```

## Troubleshooting

### Check ClawdBot health:
```bash
clawdbot doctor
clawdbot health
```

### View logs:
```bash
clawdbot logs
```

### Check if ClawdBot is in PATH:
```bash
which clawdbot
echo $PATH
```

### Reload shell environment:
```bash
exec bash
```

### Memory issues (for servers with limited RAM):
```bash
export NODE_OPTIONS="--max-old-space-size=2048"
```

Add this to your `~/.bashrc` or `~/.profile` to make it permanent.

## Connecting Messaging Apps

After installation, you can connect various messaging platforms:

- Telegram
- WhatsApp
- Discord
- Slack
- Signal
- iMessage (macOS only)

Use the setup wizard or:
```bash
clawdbot configure
```

## Useful Commands

```bash
# Check version
clawdbot --version

# Run health check
clawdbot doctor

# View gateway status
clawdbot health

# View logs
clawdbot logs

# Configure settings
clawdbot configure

# Start gateway
clawdbot gateway --bind lan --port 18789

# Open dashboard
clawdbot dashboard
```

## Additional Resources

- Official Documentation: https://docs.clawd.bot/install
- Installation Video: https://www.youtube.com/watch?v=JellpMl8sEs
- DigitalOcean Setup Guide: https://gist.github.com/dabit3/42cce744beaa6a0d47d6a6783e443636
- Security Guide: https://lukasniessen.medium.com/clawdbot-setup-guide-how-to-not-get-hacked-63bc951cbd90

## Support

For issues and questions:
- Check the official documentation
- Run `clawdbot doctor` for diagnostics
- Review logs with `clawdbot logs`
- Visit the ClawdBot community forums

---

**Note:** This guide assumes you have SSH access to your server. If you don't have SSH credentials, you'll need to obtain them from your server provider or system administrator.
