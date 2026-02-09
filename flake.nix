{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    anyrun = {
      url = "github:anyrun-org/anyrun";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, anyrun, home-manager, ...}: {
    nixosConfigurations."helios" =
      nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
	  ./configuration.nix          # brings in fileSystems."/".device :contentReference[oaicite:3]{index=3}
          ./hardware-configuration.nix # generated mounts, including root :contentReference[oaicite:4]{index=4}
          # Install the Anyrun binary into systemPackages
          { environment.systemPackages = [ anyrun.packages.x86_64-linux.anyrun-with-all-plugins ]; }
        ];
      };
  };
}

