#!/usr/bin/env bash
# Run as root from the extracted directory on the NixOS installer.
set -euo pipefail
key=$(realpath "${1:?Provide a path to your SSH public key}")
cd "$(dirname "$0")/.."
mountpoint -q /mnt && mountpoint -q /mnt/boot && test -d /sys/firmware/efi || {
  echo "Boot in UEFI mode and mount root at /mnt and the EFI partition at /mnt/boot." >&2
  exit 1
}
[[ $(awk 'NF {n++} END {print n}' "$key") == 1 ]] && grep -q '^ssh-ed25519 ' "$key" && ssh-keygen -lf "$key" || {
  echo "Expected one Ed25519 public key." >&2
  exit 1
}
dest=/mnt/etc/nixos
for f in flake.nix flake.lock host module configuration.nix hardware-configuration.nix; do
  if [[ -e $dest/$f ]]; then echo "Existing $dest/$f, stopping." >&2; exit 1; fi
done
hardware=$(mktemp)
trap 'rm -f "$hardware"' EXIT
nixos-generate-config --root /mnt --show-hardware-config > "$hardware"
install -d "$dest/host/catbox"
install -m644 flake.nix flake.lock "$dest/"
cp -R module "$dest/"
install -m644 host/common.nix "$dest/host/"
install -m644 host/catbox/configuration.nix "$dest/host/catbox/"
install -m644 "$hardware" "$dest/host/catbox/hardware-configuration.nix"
install -m644 "$key" "$dest/host/catbox/authorized_keys"
echo "Review $dest/host/catbox/hardware-configuration.nix before installing."
