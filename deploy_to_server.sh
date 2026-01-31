#!/bin/bash

###############################################################################
# ClawdBot Deployment Helper Script
# This script helps you deploy ClawdBot to your remote server
###############################################################################

echo "=========================================="
echo "ClawdBot Remote Deployment Helper"
echo "=========================================="
echo ""

# Color codes
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

print_info() {
    echo -e "${YELLOW}ℹ $1${NC}"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Check if install script exists
if [ ! -f "install_clawdbot.sh" ]; then
    print_error "install_clawdbot.sh not found in current directory"
    exit 1
fi

print_info "This script will help you deploy ClawdBot to your remote server"
echo ""

# Get server details
read -p "Enter server IP or hostname: " SERVER_HOST
read -p "Enter username: " SERVER_USER
read -p "Enter SSH key path (press Enter for default ~/.ssh/id_rsa): " SSH_KEY

if [ -z "$SSH_KEY" ]; then
    SSH_KEY="$HOME/.ssh/id_rsa"
fi

# Build SSH command
if [ -f "$SSH_KEY" ]; then
    SSH_CMD="ssh -i $SSH_KEY"
    SCP_CMD="scp -i $SSH_KEY"
    print_info "Using SSH key: $SSH_KEY"
else
    SSH_CMD="ssh"
    SCP_CMD="scp"
    print_info "Using password authentication"
fi

SERVER="$SERVER_USER@$SERVER_HOST"

echo ""
print_info "Target server: $SERVER"
echo ""

# Test connection
print_info "Testing SSH connection..."
if $SSH_CMD -o ConnectTimeout=5 -o BatchMode=yes $SERVER "echo 'Connection successful'" 2>/dev/null; then
    print_success "SSH connection successful"
else
    print_error "Cannot connect to server. Please check your credentials."
    print_info "You can still copy the installation script manually:"
    echo "  $SCP_CMD install_clawdbot.sh $SERVER:/tmp/"
    exit 1
fi

echo ""
print_info "Choose deployment method:"
echo "1) Copy script and run interactively (recommended)"
echo "2) Copy script only (you run it manually)"
echo "3) Execute script remotely (non-interactive)"
echo ""
read -p "Enter choice [1-3]: " CHOICE

case $CHOICE in
    1)
        print_info "Copying installation script to server..."
        $SCP_CMD install_clawdbot.sh $SERVER:/tmp/
        print_success "Script copied to /tmp/install_clawdbot.sh"
        
        echo ""
        print_info "Connecting to server and running installation..."
        $SSH_CMD -t $SERVER "cd /tmp && chmod +x install_clawdbot.sh && ./install_clawdbot.sh"
        ;;
    2)
        print_info "Copying installation script to server..."
        $SCP_CMD install_clawdbot.sh $SERVER:/tmp/
        print_success "Script copied to /tmp/install_clawdbot.sh"
        
        echo ""
        print_info "To run the installation, SSH into your server and execute:"
        echo "  ssh $SERVER"
        echo "  cd /tmp"
        echo "  chmod +x install_clawdbot.sh"
        echo "  ./install_clawdbot.sh"
        ;;
    3)
        print_info "Executing installation script remotely..."
        $SSH_CMD $SERVER 'bash -s' < install_clawdbot.sh
        print_success "Remote installation completed"
        ;;
    *)
        print_error "Invalid choice"
        exit 1
        ;;
esac

echo ""
print_success "Deployment process completed!"
echo ""
print_info "Next steps:"
echo "1. SSH into your server: $SSH_CMD $SERVER"
echo "2. Run setup wizard: clawdbot setup --wizard"
echo "3. Start gateway: clawdbot gateway --bind lan --port 18789"
echo "4. Create SSH tunnel: $SSH_CMD -L 18789:127.0.0.1:18789 $SERVER"
echo "5. Open browser: http://127.0.0.1:18789"
echo ""
