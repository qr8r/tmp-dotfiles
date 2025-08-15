{
  description = "Dotfiles dev shell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          pkgs.neovim
					pkgs.nodejs
					pkgs.unzip
        ];

        shellHook = ''
          export XDG_CONFIG_HOME=$PWD/.config
          export XDG_DATA_HOME=$PWD/.local/share
          export XDG_CACHE_HOME=$PWD/.cache

          mkdir -p $XDG_CONFIG_HOME $XDG_DATA_HOME $XDG_CACHE_HOME
        '';
      };
    };
}

