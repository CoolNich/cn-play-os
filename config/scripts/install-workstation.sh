#!/usr/bin/env bash
set -oue pipefail

dnf group install -y workstation-product-environment
systemctl set-default graphical.target
systemctl enable gdm.service
