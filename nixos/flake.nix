{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.mocktail.url = "github:komaruworld/mocktail";
  inputs.mime.url = "git+https://code.vexcited.com/mime/mime.git";
  inputs.waydroid-nvidia-nix.url = "github:yigexuanmu/waydroid-nvidia-nix";


  outputs = { self, nixpkgs, mocktail, mime, waydroid-nvidia-nix, ... }@inputs: {
    nixosConfigurations = {
      nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {inherit inputs; };
        modules = [
           ./configuration.nix
           ./imports/packages.nix
           mime.nixosModules.default
        { programs.mime.enable = true; }
        ];
      };
    };
  };
}
