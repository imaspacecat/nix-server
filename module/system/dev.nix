{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    python3
    uv
    ruff

    jq
    sqlite
    duckdb
    postgresql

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
