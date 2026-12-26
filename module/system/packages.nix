{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    vim
    tmux
    htop
    btop
    fastfetch
    smartmontools
  ];
}
