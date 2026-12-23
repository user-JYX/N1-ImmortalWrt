#!/usr/bin/env bash
set -euo pipefail

config_file="${1:-.config}"

required=(
  CONFIG_TARGET_armsr
  CONFIG_TARGET_armsr_armv8
  CONFIG_TARGET_armsr_armv8_DEVICE_generic
  CONFIG_PACKAGE_luci
  CONFIG_PACKAGE_luci-ssl
  CONFIG_PACKAGE_luci-i18n-base-zh-cn
  CONFIG_PACKAGE_luci-theme-argon
  CONFIG_PACKAGE_ca-bundle
  CONFIG_PACKAGE_curl
  CONFIG_PACKAGE_kmod-tun
  CONFIG_PACKAGE_kmod-nft-tproxy
  CONFIG_PACKAGE_kmod-sched-core
  CONFIG_PACKAGE_kmod-sched-bpf
  CONFIG_PACKAGE_kmod-veth
  CONFIG_PACKAGE_kmod-nft-core
  CONFIG_PACKAGE_kmod-nft-queue
  CONFIG_PACKAGE_kmod-nfnetlink-queue
  CONFIG_PACKAGE_kmod-nf-conntrack
  CONFIG_PACKAGE_bash
  CONFIG_PACKAGE_btrfs-progs
  CONFIG_PACKAGE_dosfstools
  CONFIG_PACKAGE_e2fsprogs
  CONFIG_PACKAGE_fdisk
  CONFIG_PACKAGE_uuidgen
)

for symbol in "${required[@]}"; do
  grep -qx "${symbol}=y" "${config_file}" || {
    echo "Required build symbol is missing: ${symbol}" >&2
    exit 1
  }
done

for excluded in \
  CONFIG_PACKAGE_luci-app-passwall \
  CONFIG_PACKAGE_luci-app-passwall2 \
  CONFIG_PACKAGE_luci-app-openclash \
  CONFIG_PACKAGE_luci-app-nikki \
  CONFIG_PACKAGE_docker \
  CONFIG_PACKAGE_dockerd \
  CONFIG_PACKAGE_samba4-server \
  CONFIG_PACKAGE_transmission-daemon; do
  if grep -qx "${excluded}=y" "${config_file}"; then
    echo "Unexpected optional package selected: ${excluded}" >&2
    exit 1
  fi
done

echo 'Minimal N1 configuration checks passed.'
