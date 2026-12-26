{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    vim
    tmux
    htop
    python3
    uv
    sqlite
  ];
}
