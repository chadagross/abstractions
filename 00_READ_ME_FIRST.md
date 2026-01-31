# 🤖 ClawdBot SSH Installation Package

## ⚠️ IMPORTANT: Read This First

I've created a **complete ClawdBot installation package** for you. Since SSH credentials were not provided in your request, I cannot directly connect to your server. However, **all the tools you need are ready to use**.

## 📦 What Was Created

I've prepared **7 comprehensive files** to help you install ClawdBot on your remote server:

| File | Size | Purpose |
|------|------|---------|
| **START_HERE.txt** | 3.5 KB | Quick start guide (read this first!) |
| **INSTALLATION_SUMMARY.md** | 5.5 KB | Complete overview and summary |
| **README_CLAWDBOT.md** | 4.8 KB | Main documentation |
| **install_clawdbot.sh** | 6.3 KB | Automated installation script ⭐ |
| **deploy_to_server.sh** | 3.6 KB | Interactive deployment helper ⭐ |
| **SSH_INSTALL_GUIDE.md** | 6.0 KB | Comprehensive step-by-step guide |
| **QUICK_SSH_COMMANDS.md** | 4.3 KB | Quick command reference |

**Total package size:** ~34 KB

## 🚀 Quick Start (Choose One Method)

### Method 1: Interactive Helper (Easiest) ⭐ RECOMMENDED

```bash
./deploy_to_server.sh
```

This script will:
- Ask for your server details (IP, username, SSH key)
- Test the connection
- Copy and execute the installation automatically

### Method 2: Manual Transfer

```bash
# 1. Copy script to your server
scp install_clawdbot.sh user@your-server-ip:/tmp/

# 2. SSH into your server
ssh user@your-server-ip

# 3. Run the installation
cd /tmp
chmod +x install_clawdbot.sh
./install_clawdbot.sh
```

### Method 3: One-Line Remote Execution

```bash
ssh user@your-server-ip 'bash -s' < install_clawdbot.sh
```

### Method 4: Direct Installation (Fastest)

SSH into your server and run:

```bash
curl -fsSL https://clawd.bot/install.sh | bash && exec bash && clawdbot setup --wizard
```

## 📋 Prerequisites

Before you begin, make sure you have:

- ✅ **Server IP or hostname** (e.g., 192.168.1.100 or server.example.com)
- ✅ **SSH username** (e.g., ubuntu, ec2-user, root)
- ✅ **SSH credentials** (password or SSH key file)
- ✅ **Linux server** (Amazon Linux 2023, Ubuntu, Debian, CentOS, RHEL, Fedora)
- ✅ **Root or sudo access** on the server
- ✅ **Minimum 1GB RAM** (2GB recommended)

## 🎯 What the Installation Does

The `install_clawdbot.sh` script automatically:

1. ✅ Detects your Linux distribution
2. ✅ Installs Node.js 22+ (if needed)
3. ✅ Installs ClawdBot via official installer
4. ✅ Verifies the installation
5. ✅ Runs health checks
6. ✅ Optionally configures firewall
7. ✅ Provides next steps

## 🔧 After Installation

Once ClawdBot is installed on your server:

### 1. Run the Setup Wizard
```bash
clawdbot setup --wizard
```

This configures:
- AI model providers (OpenAI, Anthropic, etc.)
- API keys
- Basic settings

### 2. Start the Gateway
```bash
clawdbot gateway --bind lan --port 18789
```

### 3. Access Remotely via SSH Tunnel

On your **local machine**:
```bash
ssh -L 18789:127.0.0.1:18789 user@your-server-ip
```

Then open in your browser: **http://127.0.0.1:18789**

## 🔒 Security Recommendations

After installation, secure your setup:

1. **Disable SSH password authentication**
2. **Enable firewall** (UFW or firewalld)
3. **Install Tailscale** for secure remote access
4. **Configure ClawdBot DM policy** to "owner-only"

The installation script includes optional security configurations.

## 📖 Documentation Guide

**Start here:**
1. **START_HERE.txt** - Quick overview (you're reading the markdown version)
2. **INSTALLATION_SUMMARY.md** - Complete summary with all details

**For detailed guidance:**
3. **README_CLAWDBOT.md** - Main documentation with all options
4. **SSH_INSTALL_GUIDE.md** - Step-by-step installation guide

**For quick reference:**
5. **QUICK_SSH_COMMANDS.md** - Copy-paste ready commands

**Scripts:**
6. **deploy_to_server.sh** - Interactive deployment helper
7. **install_clawdbot.sh** - Automated installation script

## 🎯 Common Cloud Provider Examples

### AWS EC2
```bash
ssh -i "your-key.pem" ec2-user@ec2-xx-xx-xx-xx.compute.amazonaws.com
```

### DigitalOcean
```bash
ssh root@your-droplet-ip
```

### Google Cloud
```bash
gcloud compute ssh instance-name
```

### Azure
```bash
ssh azureuser@your-vm-ip
```

### Linode
```bash
ssh root@your-linode-ip
```

## 🆘 Troubleshooting

### Can't connect via SSH?
```bash
# Test connection
ping your-server-ip

# Verbose SSH output
ssh -v user@your-server-ip

# Check SSH key permissions
chmod 600 ~/.ssh/id_rsa
```

### Installation failed?
```bash
# Check Node.js version
node -v  # Should be v22.x.x or higher

# Run ClawdBot diagnostics
clawdbot doctor

# View logs
clawdbot logs

# Reload shell
exec bash
```

## 🎉 What is ClawdBot?

ClawdBot is a **self-hosted AI assistant** that provides:

- ✅ **Complete data privacy** - Runs on your hardware
- ✅ **Offline capability** - Works locally
- ✅ **Multi-platform support** - Telegram, WhatsApp, Discord, Slack, Signal, etc.
- ✅ **Tool integration** - Email, calendar, files, shell commands
- ✅ **Open source** - Fully customizable
- ✅ **No vendor lock-in** - You control everything

## 📚 Additional Resources

- **Official Documentation:** https://docs.clawd.bot/install
- **Video Tutorial:** https://www.youtube.com/watch?v=JellpMl8sEs
- **DigitalOcean Setup Guide:** https://gist.github.com/dabit3/42cce744beaa6a0d47d6a6783e443636
- **Security Guide:** https://lukasniessen.medium.com/clawdbot-setup-guide-how-to-not-get-hacked-63bc951cbd90

## ✅ Next Steps

1. **Gather your SSH credentials** (server IP, username, SSH key/password)
2. **Choose an installation method** from the Quick Start section above
3. **Run the installation** on your server
4. **Configure ClawdBot** using the setup wizard
5. **Connect messaging apps** (Telegram, WhatsApp, etc.)
6. **Set up security** (firewall, SSH hardening)
7. **Enjoy your self-hosted AI assistant!**

---

## 💡 Recommended Path

**For the easiest experience:**

1. Run `./deploy_to_server.sh` and follow the prompts
2. After installation, run `clawdbot setup --wizard` on your server
3. Start the gateway with `clawdbot gateway --bind lan --port 18789`
4. Create an SSH tunnel and access the dashboard

**For the fastest installation:**

1. SSH into your server
2. Run: `curl -fsSL https://clawd.bot/install.sh | bash && exec bash && clawdbot setup --wizard`
3. Follow the setup wizard

---

## ⚠️ Important Note

This installation package was created in a **sandbox environment**. I cannot directly SSH into your server without credentials. However, all the scripts and documentation are ready to use - you just need to provide your server details and execute the installation.

**The tools are ready. You just need to run them on your actual server!**

---

**Questions?** Check the detailed guides in the documentation files or visit the official ClawdBot documentation.

**Ready to install?** Start with `./deploy_to_server.sh` for a guided experience!
