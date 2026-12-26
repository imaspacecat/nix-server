# catbox • headless NixOS 26.11

Assumes UEFI, NetworkManager (Wi-Fi or Ethernet), and a fresh install. The account is
homecat and the timezone is America/Chicago. See the file map below.
No desktop or CUDA stack is configured. Ryzen microcode updates are enabled.
Keep the GTX 1660 Super available for local setup, especially if your Ryzen lacks integrated graphics.

## Install

1. Back up the PC. On your client, create a dedicated key with
   `ssh-keygen -t ed25519 -f ~/.ssh/catbox`. Choose a passphrase.
   Copy only catbox.pub and this extracted folder to a USB stick.
2. Boot the [minimal x86-64 installer](https://nixos.org/download/) in UEFI mode.
   Connect Ethernet. Run `sudo -i` and `lsblk -f`. Follow the
   [NixOS manual](https://nixos.org/manual/nixos/stable/#sec-installation-manual)
   through partitioning, formatting and mounting. Formatting erases data.
   For a dedicated disk use GPT, a 1 GiB FAT32 EFI system partition mounted
   at /mnt/boot and an ext4 root mounted at /mnt first. An encrypted root
   needs an unlock plan for unattended reboots.
3. Mount the USB containing your files (for example at /media), enter the
   extracted nix-server directory and run as root, adjusting the key path.

       bash scripts/stage.sh /media/catbox.pub
       cat /mnt/etc/nixos/host/catbox/hardware-configuration.nix
       nixos-install --flake /mnt/etc/nixos#catbox

   The script generates the PC's hardware config and copies your public key.
   Never install the sample hardware file directly. Verify the actual mount
   points and UUIDs against lsblk before running nixos-install. Set the root
   password when prompted. Reboot from the installed disk.
4. Log in locally as root. Set a password for sudo and local recovery, then run

       passwd homecat
       tailscale up
       tailscale ip -4
       ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub

   Open the login URL on your client. Join the same tailnet on the client
   using [Tailscale](https://tailscale.com/kb/1017/install). Replace SERVER_IP
   with the printed Tailscale address and compare the fingerprint on first login.

       ssh -i ~/.ssh/catbox homecat@SERVER_IP

   Keep the console until you have tested sudo and reconnected after a reboot.
   Ordinary OpenSSH accepts keys over tailscale0. Leave router port forwarding off.
   Restrict tailnet access to your devices and check the server's node key expiry
   before leaving it unattended.

## Operations

- For interactive work use `tmux new -s work`, detach with Ctrl-b then d,
  and reconnect with `tmux attach -t work`. Sessions end at reboot.
- For continuous collectors, use one systemd service per program with a
  dedicated user, Restart=on-failure and RestartSec=10s. Retry network outages
  in the app. Store timestamps in UTC and deduplicate on restart. Start with
  SQLite on local SSD storage. Use SQLite's .backup command for live backups,
  copy backups off the PC and test restoring them. Monitor free space with df -h.
- Keep API keys outside the flake and Nix store. Use systemd LoadCredential
  with a root-only source file. Keep data collection separate from trade execution.
- Set firmware to restore power after AC loss. Consider a UPS.
- Review updates regularly. From /etc/nixos run `sudo nix flake update`,
  then `sudo nixos-rebuild test --flake .#catbox`. Verify a second SSH session
  before `sudo nixos-rebuild switch --flake .#catbox`. Keep console access handy.
  Use the previous boot generation for recovery. Weekly garbage collection
  removes generations older than 30 days. Back up /etc/nixos separately.

## Where to edit

- `host/catbox/configuration.nix` sets boot, CPU and host settings.
- `host/catbox/authorized_keys` holds public keys, one per line.
- `host/common.nix` sets the timezone and Nix defaults.
- `module/default.nix` lists active modules. To add a bot, create
  `module/system/my-bot.nix` and add `./system/my-bot.nix` to imports.
- In `module/system/`, edit `packages.nix` for installed tools,
  `network.nix` for Tailscale and firewall rules, `ssh.nix` for sshd,
  `user.nix` for account settings and `maintenance.nix` for sleep, logs and GC.

Run `nix build .#nixosConfigurations.catbox.config.system.build.toplevel --no-link`
from the flake directory to build without activating.
