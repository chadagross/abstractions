# ClawdBot SSH Installation - Summary

## 📦 Installation Package Created

I've created a complete ClawdBot installation package for your remote server. Since SSH credentials were not provided, I've prepared all the necessary scripts and documentation for you to use.

## 📁 Files Created

1. **install_clawdbot.sh** (6.3 KB) - Executable installation script
2. **README_CLAWDBOT.md** (4.8 KB) - Main documentation
3. **SSH_INSTALL_GUIDE.md** (6.0 KB) - Comprehensive installation guide
4. **QUICK_SSH_COMMANDS.md** (4.3 KB) - Quick command reference

## 🚀 How to Use

### Step 1: Connect to Your Server

You'll need your SSH credentials:
- Server IP or hostname
- Username
- SSH key or password

Example:
```bash
ssh username@your-server-ip
```

### Step 2: Choose an Installation Method

#### **Method A: Transfer and Run Script (Recommended)**

1. Copy the script to your server:
   ```bash
   scp install_clawdbot.sh user@your-server-ip:/tmp/
   ```

2. SSH in and execute:
   ```bash
   ssh user@your-server-ip
   cd /tmp
   chmod +x install_clawdbot.sh
   ./install_clawdbot.sh
   ```

#### **Method B: Remote Execution**

Execute the script directly without copying:
```bash
ssh user@your-server-ip 'bash -s' < install_clawdbot.sh
```

#### **Method C: Manual Installation**

SSH into your server and run:
```bash
curl -fsSL https://clawd.bot/install.sh | bash
exec bash
clawdbot setup --wizard
```

## 🎯 What the Script Does

The `install_clawdbot.sh` script automatically:

1. ✅ Detects your Linux distribution (Amazon Linux, Ubuntu, Debian, CentOS, RHEL, Fedora)
2. ✅ Checks for and installs Node.js 22+ if needed
3. ✅ Installs ClawdBot using the official installer
4. ✅ Verifies the installation
5. ✅ Runs health checks
6. ✅ Optionally configures firewall
7. ✅ Provides next steps

## 📋 System Requirements

- **OS:** Amazon Linux 2023, Ubuntu 20.04+, Debian 10+, CentOS 7+, RHEL 7+, or Fedora 30+
- **RAM:** Minimum 1GB (2GB recommended)
- **Node.js:** Version 22+ (script installs automatically)
- **Access:** Root or sudo privileges
- **Network:** Internet connection required

## 🔧 Post-Installation Steps

After the script completes:

1. **Run the setup wizard:**
   ```bash
   clawdbot setup --wizard
   ```

2. **Start the gateway:**
   ```bash
   clawdbot gateway --bind lan --port 18789
   ```

3. **Access remotely via SSH tunnel:**
   
   On your local machine:
   ```bash
   ssh -L 18789:127.0.0.1:18789 user@your-server-ip
   ```
   
   Then open in browser: http://127.0.0.1:18789

## 🔒 Security Recommendations

The installation script includes optional security features:

- **Firewall configuration** (UFW or firewalld)
- **SSH hardening** (disable password auth, disable root login)
- **Tailscale integration** for secure remote access

After installation, consider:
1. Disabling SSH password authentication
2. Enabling firewall
3. Installing Tailscale for secure access
4. Configuring ClawdBot DM policy to "owner-only"

## 📚 Documentation Reference

- **README_CLAWDBOT.md** - Start here for overview and quick start
- **SSH_INSTALL_GUIDE.md** - Detailed installation guide with all options
- **QUICK_SSH_COMMANDS.md** - Quick reference for copy-paste commands

## 🆘 Troubleshooting

If you encounter issues:

```bash
# Check ClawdBot health
clawdbot doctor

# View logs
clawdbot logs

# Verify Node.js version
node -v  # Should be v22.x.x or higher

# Reload shell
exec bash

# Check if ClawdBot is in PATH
which clawdbot
```

## 🎉 What You'll Get

ClawdBot is a self-hosted AI assistant that provides:

- ✅ **Complete data privacy** - Runs on your hardware
- ✅ **Offline capability** - Works locally
- ✅ **Multi-platform support** - Telegram, WhatsApp, Discord, Slack, Signal, etc.
- ✅ **Tool integration** - Email, calendar, files, shell commands
- ✅ **Open source** - Fully customizable
- ✅ **No vendor lock-in** - You control everything

## 📞 Common Cloud Provider Examples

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

## ⚡ Quick Start Command

For the fastest installation, SSH into your server and run:

```bash
curl -fsSL https://clawd.bot/install.sh | bash && exec bash && clawdbot setup --wizard
```

## 📖 Additional Resources

- **Official Docs:** https://docs.clawd.bot/install
- **Video Tutorial:** https://www.youtube.com/watch?v=JellpMl8sEs
- **DigitalOcean Guide:** https://gist.github.com/dabit3/42cce744beaa6a0d47d6a6783e443636
- **Security Guide:** https://lukasniessen.medium.com/clawdbot-setup-guide-how-to-not-get-hacked-63bc951cbd90

## ✅ Next Steps

1. **Gather your SSH credentials** (server IP, username, SSH key/password)
2. **Choose an installation method** from above
3. **Run the installation** on your server
4. **Configure ClawdBot** using the setup wizard
5. **Connect messaging apps** (Telegram, WhatsApp, etc.)
6. **Set up security** (firewall, SSH hardening)
7. **Enjoy your self-hosted AI assistant!**

---

**Note:** Since I'm running in a sandbox environment without access to your server credentials, I cannot directly SSH into your server. However, all the tools and scripts you need are now ready to use. Simply follow the instructions above with your actual server credentials.

**Need help?** Refer to the detailed guides in the documentation files created above.
