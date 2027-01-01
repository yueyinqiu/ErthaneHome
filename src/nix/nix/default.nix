{
  pkgs,
  config, 
  lib,
  ...
}:
{
  my.packages.nix = pkgs.nix;

  nix.package = config.my.packages.nix;

  nix.settings.substituters = [
    "https://mirror.nju.edu.cn/nix-channels/store"
    "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
    "https://mirrors.cernet.edu.cn/nix-channels/store"
    "https://mirrors.ustc.edu.cn/nix-channels/store"
    "https://cache.nixos.org/"
  ];

  xdg.configFile."nix/access-tokens.conf.example".text = ''
    access-tokens = github.com=ghp_XXXXXX
  '';
  nix.extraOptions = ''
    !include ${config.xdg.configHome}/nix/access-tokens.conf
  '';

  home.packages = [
    (pkgs.writeShellApplication {
      name = "d";
      text = lib.escapeShellArgs [
        "exec"
        "nix"
        "develop"
      ];
    })
  ];
}
