{
	description = "my config";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		glimpse.url = "github:alex-oleshkevich/glimpse";
	};

	outputs = { self, nixpkgs, home-manager, glimpse,  ... }: {
		nixosConfigurations.very-powerful-pc = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";
			modules = [
				./configuration.nix
				glimpse.nixosModules.default
				({ pkgs, ... }: {
					services.glimpse = {
						enable = true;
						package = glimpse.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
							buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.libgit2 ];
						});
					};
				})
				home-manager.nixosModules.home-manager
				{
					home-manager.useGlobalPkgs = true;
					home-manager.useUserPackages = true;
					home-manager.backupFileExtension = "backup";
					home-manager.users.kwan = import ./home.nix;
				}
			];
		};
	};
}
