{
  config,
  nixpak,
  nix-pkgs,
  ...
}:
let
  shotori = config.my.lib.mkNixPak {
    config =
      { sloth, ... }:
      {
        imports = [
          nixpak.nixpakModules.gui-base
          nixpak.nixpakModules.network
        ];

        app.package = nix-pkgs.shotori-bin;
        app.binPath = "bin/shotori";

        dbus.policies = {
          "top.mengh04.shotori" = "own";
          "top.mengh04.shotori.*" = "own";
          "org.freedesktop.Notifications" = "talk";
        };

        bubblewrap = {
          bind.rw = [
            [ (sloth.mkdir (sloth.concat' "/tmp/nixpak-" sloth.instanceId)) "/tmp" ]
            [
              (sloth.mkdir sloth.appDataDir)
              config.home.homeDirectory
            ]
            "${config.xdg.configHome}/shotori"
            config.my.paths.s
          ];

          bind.ro = [
            "/etc"
          ];

          env = {
            TMPDIR = "/tmp";
          };
        };
      };
  };
in
{
  my.packages.shotori-bin = shotori.config.env;

  xdg.configFile."shotori/settings.toml".text = ''
    [notify]
    on_copy = false
  '';

  home.packages = [
    config.my.packages.shotori-bin
  ];
}