# ClawdBot Installation Package

This package contains everything you need to install ClawdBot on your remote server via SSH.

## 📦 Package Contents

1. **install_clawdbot.sh** - Automated installation script
2. **SSH_INSTALL_GUIDE.md** - Comprehensive installation guide
3. **QUICK_SSH_COMMANDS.md** - Quick reference for SSH commands

## 🚀 Quick Start

### Option 1: Automated Installation (Recommended)

1. Copy the script to your server:
   ```bash
   scp install_clawdbot.sh user@your-server-ip:/tmp/
   ```

2. SSH into your server and run:
   ```bash
   ssh user@your-server-ip
   cd /tmp
   chmod +x install_clawdbot.sh
   ./install_clawdbot.sh
   ```

### Option 2: One-Line Remote Installation

```bash
ssh user@your-server-ip 'bash -s' < install_clawdbot.sh
```

### Option 3: Direct SSH Installation

```bash
ssh user@your-server-ip
curl -fsSL https://clawd.bot/install.sh | bash
exec bash
clawdbot setup --wizard
```

## 📋 Prerequisites

- Remote Linux server (Ubuntu, Debian, Amazon Linux 2023, CentOS, RHEL, or Fedora)
- SSH access credentials (username, hostname/IP, SSH key or password)
- Server with at least 1GB RAM (2GB recommended)

## 🔑 SSH Connection Examples

### Standard connection:
```bash
ssh username@server-ip
```

### With SSH key:
```bash
ssh -i /path/to/key.pem username@server-ip
```

### Common cloud providers:
```bash
# AWS EC2
ssh -i "key.pem" ec2-user@ec2-xx-xx-xx-xx.compute.amazonaws.com

# DigitalOcean
ssh root@droplet-ip

# Google Cloud
gcloud compute ssh instance-name

# Azure
ssh azureuser@vm-ip
```

## 📖 Documentation

- **SSH_INSTALL_GUIDE.md** - Full installation guide with:
  - Multiple installation methods
  - Post-installation configuration
  - Security best practices
  - Running as a systemd service
  - Troubleshooting tips

- **QUICK_SSH_COMMANDS.md** - Quick reference with:
  - Copy-paste ready commands
  - SSH connection methods
  - Remote execution examples
  - Common provider examples

## 🛠️ What the Installation Script Does

1. Detects your Linux distribution
2. Installs Node.js 22+ (if not present)
3. Installs ClawdBot via official installer or npm
4. Verifies the installation
5. Runs health checks
6. Optionally configures firewall
7. Provides next steps

## 🔒 Security Features

The installation script includes optional security configurations:
- Firewall setup (UFW or firewalld)
- SSH hardening recommendations
- Tailscale integration suggestions

## 📊 Post-Installation

After installation, you'll be able to:

1. **Run the setup wizard:**
   ```bash
   clawdbot setup --wizard
   ```

2. **Start the gateway:**
   ```bash
   clawdbot gateway --bind lan --port 18789
   ```

3. **Access the dashboard remotely:**
   ```bash
   # On your local machine
   ssh -L 18789:127.0.0.1:18789 user@server-ip
   # Then open: http://127.0.0.1:18789
   ```

## 🎯 Supported Operating Systems

- ✅ Amazon Linux 2023
- ✅ Ubuntu 20.04+
- ✅ Debian 10+
- ✅ CentOS 7+
- ✅ RHEL 7+
- ✅ Fedora 30+

## 🆘 Troubleshooting

If you encounter issues:

1. **Check ClawdBot health:**
   ```bash
   clawdbot doctor
   ```

2. **View logs:**
   ```bash
   clawdbot logs
   ```

3. **Verify Node.js version:**
   ```bash
   node -v  # Should be v22.x.x or higher
   ```

4. **Reload shell environment:**
   ```bash
   exec bash
   ```

## 📚 Additional Resources

- Official Documentation: https://docs.clawd.bot/install
- Installation Video: https://www.youtube.com/watch?v=JellpMl8sEs
- DigitalOcean Guide: https://gist.github.com/dabit3/42cce744beaa6a0d47d6a6783e443636
- Security Guide: https://lukasniessen.medium.com/clawdbot-setup-guide-how-to-not-get-hacked-63bc951cbd90

## ⚠️ Important Notes

1. **SSH Credentials Required:** You need valid SSH credentials to connect to your server
2. **Root or Sudo Access:** Installation requires root or sudo privileges
3. **Internet Connection:** Server needs internet access to download packages
4. **Firewall:** Ensure SSH port (22) is accessible before configuring firewall

## 🎉 What is ClawdBot?

ClawdBot is a self-hosted AI assistant that:
- Runs on your own hardware for complete data privacy
- Works offline and locally
- Supports multiple messaging platforms (Telegram, WhatsApp, Discord, Slack, etc.)
- Integrates with email, calendar, files, and shell commands
- Is fully customizable and open source

## 💡 Next Steps After Installation

1. Configure AI model providers (OpenAI, Anthropic, etc.)
2. Set up messaging app integrations
3. Configure security settings
4. Set up as a systemd service for auto-start
5. Configure firewall rules
6. Consider installing Tailscale for secure remote access

---

**Ready to install?** Choose one of the installation methods above and follow the instructions!

For detailed step-by-step guidance, see **SSH_INSTALL_GUIDE.md**.

For quick command references, see **QUICK_SSH_COMMANDS.md**.
