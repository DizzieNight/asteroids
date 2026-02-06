{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }@inputs: 
  let
        system = "x86_64-linux";
        pkgs = import nixpkgs { 
            system = system; 
            config = {
                allowUnfree = true; 
            };
       };
  in
  {
    androidEnv = pkgs.androidenv.override { licenseAccepted = true; };
    devShells.${system}.default = pkgs.mkShell {
       packages = with pkgs; [
        uv
        python3
        jq
       ];
       shellHook = ''
            exec ${pkgs.zsh}/bin/zsh
       '';
    };
  };
}
