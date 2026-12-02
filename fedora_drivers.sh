#!/usr/bin/env bash
set -euo pipefail

# Fedora hardware driver installer for this laptop.
# Installs common hardware drivers/firmware, excluding LTE modem support.

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run as root: sudo bash $0"
  exit 1
fi

if [[ ! -r /etc/os-release ]]; then
  echo "Cannot detect OS (/etc/os-release missing)."
  exit 1
fi

# shellcheck disable=SC1091
. /etc/os-release
if [[ "${ID:-}" != "fedora" ]]; then
  echo "This script is intended for Fedora. Detected: ${ID:-unknown}"
  exit 1
fi

echo "==> Fedora ${VERSION_ID:-unknown} detected"
echo "==> Updating package metadata"
dnf -y makecache

echo "==> Installing base firmware, microcode, and hardware enablement packages"
dnf -y install \
  linux-firmware \
  amd-ucode-firmware \
  intel-audio-firmware \
  intel-gpu-firmware \
  intel-vsc-firmware \
  iwlwifi-dvm-firmware \
  iwlwifi-mvm-firmware \
  iwlwifi-mld-firmware \
  iwlbluetooth-firmware \
  alsa-sof-firmware \
  microcode_ctl \
  fwupd \
  fwupd-plugin-uefi-capsule-data \
  bolt \
  thunderbolt-utils \
  fprintd \
  fprintd-pam \
  libfprint \
  pciutils \
  usbutils

echo "==> Installing Intel graphics/media/VA-API drivers"
dnf -y install \
  mesa-dri-drivers \
  mesa-vulkan-drivers \
  mesa-libGL \
  mesa-libEGL \
  libva \
  libva-utils \
  libva-intel-media-driver \
  igt-gpu-tools \
  vulkan-tools

# Optional VA-API package name varies across Fedora/RPM Fusion setups.
dnf -y install mesa-va-drivers 2>/dev/null || true

echo "==> Installing audio and camera support packages"
dnf -y install \
  pipewire \
  pipewire-alsa \
  pipewire-pulseaudio \
  wireplumber \
  alsa-ucm \
  alsa-utils \
  libcamera \
  v4l-utils

echo "==> Installing network drivers/tools (excluding LTE modem)"
dnf -y install \
  NetworkManager \
  NetworkManager-wifi \
  NetworkManager-bluetooth \
  iwd \
  bluez \
  bluez-tools

echo "==> Ensuring LTE modem packages are not installed (excluded by request)"
# Quectel EM120R-GL LTE modem is intentionally excluded.
dnf -y remove \
  ModemManager \
  libqmi \
  libmbim \
  mobile-broadband-provider-info \
  2>/dev/null || true

echo "==> Refreshing firmware metadata (no automatic device updates applied)"
fwupdmgr refresh --force || true

echo "==> Done."
echo "Installed hardware drivers/firmware except LTE modem."
echo "Reboot is recommended: sudo reboot"
