{
  imports = [ ../module ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  time.timeZone = "America/Chicago";
}
