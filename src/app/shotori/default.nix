{ nix-pkgs, config, ... }: {
  my.packages.shotori-bin = nix-pkgs.shotori-bin;

  home.packages = [
    config.my.packages.shotori-bin
  ];
}