{
  inputs.nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.xz";

  outputs = inputs:
    let
      host = "catbox";
    in
    {
      nixosConfigurations.${host} = inputs.nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [ ./host/${host}/configuration.nix ];
      };
    };
}
