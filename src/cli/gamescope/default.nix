{ config, pkgs, ... }:
{
  my.packages.gamescope = pkgs.gamescope;
  home.packages = [ config.my.packages.gamescope ];
}