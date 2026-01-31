#!/bin/bash

###############################################################################
# ClawdBot Installation Script
# This script installs ClawdBot on a Linux server (Amazon Linux 2023/Ubuntu/Debian)
###############################################################################

set -e  # Exit on error

echo "=========================================="
echo "ClawdBot Installation Script"
echo "=========================================="
echo ""

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored messages
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_info() {
    echo -e "${YELLOW}ℹ $1${NC}"
}

# Detect OS
detect_os() {
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        OS=$ID
        VERSION=$VERSION_ID
    else
        print_error "Cannot detect OS"
        exit 1
    fi
    print_info "Detected OS: $OS $VERSION"
}

# Check if running as root
check_root() {
    if [ "$EUID" -eq 0 ]; then
        print_info "Running as root"
        SUDO=""
    else
        print_info "Running as non-root user"
        SUDO="sudo"
    fi
}

# Install Node.js 22+
install_nodejs() {
    print_info "Checking Node.js installation..."
    
    if command -v node &> /dev/null; then
        NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
        if [ "$NODE_VERSION" -ge 22 ]; then
            print_success "Node.js $(node -v) is already installed"
            return 0
        else
            print_info "Node.js version is too old ($(node -v)). Upgrading..."
        fi
    fi
    
    print_info "Installing Node.js 22..."
    
    case $OS in
        amzn|amazonlinux)
            # Amazon Linux 2023
            $SUDO dnf install -y curl
            curl -fsSL https://rpm.nodesource.com/setup_22.x | $SUDO bash -
            $SUDO dnf install -y nodejs
            ;;
        ubuntu|debian)
            # Ubuntu/Debian
            $SUDO apt-get update
            $SUDO apt-get install -y curl
            curl -fsSL https://deb.nodesource.com/setup_22.x | $SUDO bash -
            $SUDO apt-get install -y nodejs
            ;;
        centos|rhel|fedora)
            # CentOS/RHEL/Fedora
            $SUDO yum install -y curl
            curl -fsSL https://rpm.nodesource.com/setup_22.x | $SUDO bash -
            $SUDO yum install -y nodejs
            ;;
        *)
            print_error "Unsupported OS: $OS"
            exit 1
            ;;
    esac
    
    print_success "Node.js $(node -v) installed successfully"
}

# Install ClawdBot
install_clawdbot() {
    print_info "Installing ClawdBot..."
    
    # Try the official installation script first
    if curl -fsSL https://clawd.bot/install.sh | bash; then
        print_success "ClawdBot installed via official installer"
    else
        print_info "Official installer failed, trying npm installation..."
        
        # Fallback to npm installation
        if command -v npm &> /dev/null; then
            npm install -g clawdbot
            print_success "ClawdBot installed via npm"
        else
            print_error "npm not found. Cannot install ClawdBot"
            exit 1
        fi
    fi
}

# Verify installation
verify_installation() {
    print_info "Verifying ClawdBot installation..."
    
    # Reload shell environment
    export PATH="$PATH:$HOME/.local/bin"
    
    if command -v clawdbot &> /dev/null; then
        print_success "ClawdBot is installed and available in PATH"
        clawdbot --version || true
    else
        print_error "ClawdBot command not found in PATH"
        print_info "You may need to restart your shell or run: exec bash"
        exit 1
    fi
}

# Run health check
run_health_check() {
    print_info "Running ClawdBot health check..."
    
    if clawdbot doctor &> /dev/null; then
        print_success "ClawdBot health check passed"
    else
        print_info "ClawdBot doctor command completed (some checks may have warnings)"
    fi
}

# Setup firewall (optional)
setup_firewall() {
    print_info "Setting up firewall (optional)..."
    
    case $OS in
        ubuntu|debian)
            if command -v ufw &> /dev/null; then
                print_info "UFW firewall detected"
                read -p "Do you want to configure UFW firewall? (y/n) " -n 1 -r
                echo
                if [[ $REPLY =~ ^[Yy]$ ]]; then
                    $SUDO ufw default deny incoming
                    $SUDO ufw allow OpenSSH
                    $SUDO ufw --force enable
                    print_success "Firewall configured"
                fi
            fi
            ;;
        amzn|amazonlinux|centos|rhel|fedora)
            if command -v firewall-cmd &> /dev/null; then
                print_info "firewalld detected"
                read -p "Do you want to configure firewalld? (y/n) " -n 1 -r
                echo
                if [[ $REPLY =~ ^[Yy]$ ]]; then
                    $SUDO systemctl start firewalld
                    $SUDO systemctl enable firewalld
                    $SUDO firewall-cmd --permanent --add-service=ssh
                    $SUDO firewall-cmd --reload
                    print_success "Firewall configured"
                fi
            fi
            ;;
    esac
}

# Print next steps
print_next_steps() {
    echo ""
    echo "=========================================="
    print_success "ClawdBot Installation Complete!"
    echo "=========================================="
    echo ""
    echo "Next steps:"
    echo ""
    echo "1. Reload your shell environment:"
    echo "   exec bash"
    echo ""
    echo "2. Run the setup wizard:"
    echo "   clawdbot setup --wizard"
    echo ""
    echo "3. Start the gateway:"
    echo "   clawdbot gateway --bind lan --port 18789"
    echo ""
    echo "4. Access the dashboard:"
    echo "   clawdbot dashboard"
    echo ""
    echo "5. For remote access via SSH tunnel:"
    echo "   ssh -L 18789:127.0.0.1:18789 user@YOUR_SERVER_IP"
    echo "   Then open: http://127.0.0.1:18789"
    echo ""
    echo "For more information, visit: https://docs.clawd.bot/install"
    echo ""
}

# Main installation flow
main() {
    detect_os
    check_root
    install_nodejs
    install_clawdbot
    verify_installation
    run_health_check
    setup_firewall
    print_next_steps
}

# Run main function
main
