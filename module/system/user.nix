{ config, ... }:

{
  programs.bash.shellAliases.update = "sudo nixos-rebuild switch --flake .#${config.networking.hostName}";

  users.users.homecat = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };
}
