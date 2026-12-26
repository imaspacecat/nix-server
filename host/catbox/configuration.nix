{
  imports = [
    ./hardware-configuration.nix
    ../common.nix
  ];

  system.stateVersion = "26.11";
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  hardware.enableRedistributableFirmware = true;
  hardware.cpu.amd.updateMicrocode = true;

  networking.hostName = "catbox";
  users.users.homecat.openssh.authorizedKeys.keyFiles = [ ./authorized_keys ];
}
