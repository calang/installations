#!/usr/bin/env bash
#
# install-flatpak.sh - Install Flatpak and configure the Flathub remote
#
# Description:
#   Flatpak is a sandboxed packaging system for desktop applications.
#   Flathub is the main repository of Flatpak applications.
#   After the first installation, log out and back in so that
#   XDG_DATA_DIRS includes the Flatpak export directories
#   (apps then appear in the applications menu).
#
# Requirements:
#   - Ubuntu 24.04+
#   - sudo privileges
#   - Internet connection
#
# Usage:
#   sudo scripts/install-flatpak.sh
#
# Installation Method:
#   APT (flatpak) + Flathub remote (system-wide)
#

# Load common functions and error handling
source "$(dirname "$0")/lib/common.sh"

# ============================================================================
# Configuration
# ============================================================================

PACKAGE_NAME="flatpak"

# ============================================================================
# Pre-flight Checks
# ============================================================================

print_header "Installing $PACKAGE_NAME"

require_root

# ============================================================================
# Installation
# ============================================================================

ensure_apt_package "$PACKAGE_NAME"
ensure_flathub

# ============================================================================
# Post-Installation
# ============================================================================

if check_command "$PACKAGE_NAME"; then
    log_success "$PACKAGE_NAME installed successfully"
    record_version "$PACKAGE_NAME" "$PACKAGE_NAME --version"
    log_info "If this is the first installation, log out and back in"
else
    log_error "$PACKAGE_NAME installation failed"
    log_info "Check the log file: $LOG_FILE"
    exit 1
fi

print_separator
