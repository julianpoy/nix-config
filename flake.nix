{
  description = "Julian's NixOS configuration";
  inputs = {
    # Automatic disk management/partitioning
    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs-2611";

    # Automatic management of flatpak dependencies
    nix-flatpak.url = "github:gmodena/nix-flatpak?ref=v0.7.0";

    nixos-hardware.url = "github:NixOS/nixos-hardware";

    nixpkgs-2605.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-2611.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager-2605.url = "github:nix-community/home-manager/release-26.05";
    home-manager-2605.inputs.nixpkgs.follows = "nixpkgs-2605";
    home-manager-2611.url = "github:nix-community/home-manager/release-26.11";
    home-manager-2611.inputs.nixpkgs.follows = "nixpkgs-2611";

    plasma-manager.url = "github:nix-community/plasma-manager";
    plasma-manager.inputs.nixpkgs.follows = "nixpkgs-2611";
    plasma-manager.inputs.home-manager.follows = "home-manager-2611";

    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs-2611";

    dotfiles.url = "github:julianpoy/dotfiles";
    dotfiles.flake = false;
  };

  outputs = inputs @ {
    self,
    disko,
    ...
  }: let
    inherit
      (builtins)
      listToAttrs
      map
      readDir
      attrNames
      filter
      ;

    mkHost = {
      release,
      modules,
    }:
      inputs."nixpkgs-${release}".lib.nixosSystem {
        specialArgs = inputs;
        system = "x86_64-linux";
        modules =
          [
            inputs.disko.nixosModules.disko
            (import "${inputs."home-manager-${release}"}/nixos")
            {home-manager.extraSpecialArgs = inputs;}
          ]
          ++ modules;
      };
  in {
    devShells = let
      systems = ["x86_64-linux" "aarch64-linux" "aarch64-darwin"];
    in
      listToAttrs (map (system: {
          name = system;
          value =
            import ./devShell.nix
            {
              inherit system;
              specialArgs = inputs;
            };
        })
        systems);

    nixosConfigurations = listToAttrs (map (name: {
      inherit name;
      value = import ./hosts/${name}/default.nix {
        inherit mkHost;
        specialArgs = inputs;
      };
    }) (filter (name: name != "shared") (attrNames (readDir ./hosts))));
  };
}
