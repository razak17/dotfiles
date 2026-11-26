#!/bin/env bash

source "$DOT_MANAGER_DIR/helper.sh"

install_dev_essentials() {
  print_step "Installing Dev essentials"

  __install_package_arch github-cli

  if ! __install_package_aur cloc mongodb-compass-bin slack-desktop \
    dbeaver visual-studio-code-bin cloudflared; then
    # bruno-bin
    log "error" "Failed to install one or more AUR dev essentials."
    return 1
  fi

  log "success" "Dev essentials installed."
}

install_dev_essentials "$@"
