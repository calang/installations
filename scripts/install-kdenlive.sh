#!/usr/bin/env bash
#
# install-kdenlive.sh - Install Kdenlive video editor
#
# Description:
#   Kdenlive is a full-featured, multitrack, open-source video editor (KDE).
#   Installed system-wide from Flathub, and linked as the command
#   'kdenlive' in /usr/local/bin (Flatpak only provides 'flatpak run org.kde.kdenlive').
#   Re-running the script is safe: it only adds what is missing.
#
# Requirements:
#   - Ubuntu 24.04+
#   - sudo privileges
#   - Internet connection
#   - Flatpak with Flathub remote: make flatpak
#
# Usage:
#   sudo scripts/install-kdenlive.sh
#
# Installation Method:
#   Flatpak (Flathub, system-wide)
#

# Load common functions and error handling
source "$(dirname "$0")/lib/common.sh"

# ============================================================================
# Configuration
# ============================================================================

PACKAGE_NAME="kdenlive"
APP_ID="org.kde.kdenlive"

# ============================================================================
# Pre-flight Checks
# ============================================================================

print_header "Installing $PACKAGE_NAME"

require_root

# ============================================================================
# Installation and Post-Installation
# ============================================================================

install_flatpak_app_as_command "$APP_ID" "$PACKAGE_NAME"

print_separator
