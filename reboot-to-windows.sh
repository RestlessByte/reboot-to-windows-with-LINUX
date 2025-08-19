#!/usr/bin/env bash
set -e

# find number UEFI-records Windows (format Boot0001*)
BOOTNUM="$(sudo efibootmgr | grep -i 'Windows Boot Manager' | head -n1 | sed -E 's/^Boot([0-9A-Fa-f]{4}).*/\1/')"

if [[ -z "${BOOTNUM:-}" ]]; then
  echo "❌ No view 'Windows Boot Manager' in efibootmgr."
  echo "Output efibootmgr for diagnostics:"
  sudo efibootmgr
  exit 1
fi

echo "➡ One-time load in Windows: Boot${BOOTNUM}"
pm2 stop all  && sudo efibootmgr -n "${BOOTNUM}"

# Instant load
systemctl reboot
