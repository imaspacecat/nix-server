{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    curl
    websocat
    ripgrep
    fd
    fzf
    bat
    tree
    file
  ];
}
