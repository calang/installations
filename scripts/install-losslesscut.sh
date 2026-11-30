#!/usr/bin/env bash
#
# install-losslesscut.sh - Install LosslessCut
#
# Description:
#   LosslessCut cuts, merges and remuxes audio/video files without re-encoding.
#   Installed system-wide from Flathub, and linked as the command
#   'losslesscut' in /usr/local/bin (Flatpak only provides 'flatpak run no.mifi.losslesscut').
#   Re-running the script is safe: it only adds what is missing.
#
# Requirements:
#   - Ubuntu 24.04+
#   - sudo privileges
#   - Internet connection
#   - Flatpak with Flathub remote: make flatpak
#
# Usage:
#   sudo scripts/install-losslesscut.sh
#
# Installation Method:
#   Flatpak (Flathub, system-wide)
#

# Load common functions and error handling
source "$(dirname "$0")/lib/common.sh"

# ============================================================================
# Configuration
# ============================================================================

PACKAGE_NAME="losslesscut"
APP_ID="no.mifi.losslesscut"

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
