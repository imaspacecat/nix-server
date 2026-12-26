{
  imports = [
    ./hardware-configuration.nix
    ../common.nix
  ];

  system.stateVersion = "26.05";
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  hardware.enableRedistributableFirmware = true;
  hardware.cpu.amd.updateMicrocode = true;

  networking.hostName = "relay";
  users.users.spacecat.openssh.authorizedKeys.keyFiles = [ ./authorized_keys ];
}
