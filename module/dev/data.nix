{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    jq
    sqlite
    duckdb
    postgresql
  ];
}
