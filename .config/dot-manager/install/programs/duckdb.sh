#!/bin/env bash

source "$DOT_MANAGER_DIR/helper.sh"

install_binary() {
  if ! __is_program_installed "curl"; then
    log "error" "curl is required to download duckdb."
    return
  fi

  if ! curl https://install.duckdb.org | bash >>"$DOT_MANAGER_LOG" 2>&1; then
    log "error" "Failed to install duckdb."
    return 1
  fi
}

install_duckdb() {
  print_step "Installing duckdb..."

  if __is_program_installed "duckdb"; then
    log "info" "duckdb is already installed. Skipping installation."
    return
  fi

  install_binary

  log "success" "duckdb installed."
}

reinstall_duckdb() {
  print_step "Reinstalling duckdb..."

  if ! __is_program_installed "duckdb"; then
    log "error" "duckdb is not installed. Cannot reinstall."
    return 1
  fi

  install_binary

  log "success" "duckdb reinstalled."
}

do_program_install() {
  case "$1" in
  install) install_duckdb "$@" ;;
  reinstall) reinstall_duckdb "$@" ;;
  *)
    log "error" "Unknown action: $1"
    return 1
    ;;
  esac
}

if [ $# -eq 0 ]; then
  install_duckdb "$@"
else
  do_program_install "$@"
fi
