{
  config,
  pkgs,
  ...
}:
let
  app = config.my.lib.mkNixPak {
    config =
      { sloth, ... }:
      {
        app.package = pkgs.bluetui;
        app.binPath = "bin/bluetui";

        dbus.system.policies = {
          "org.bluez" = "talk";
        };

        bubblewrap = {
          sharePgid = true;
          network = false;

          bind.rw = [
            [
              (sloth.mkdir (sloth.concat' "/tmp/nixpak-" sloth.instanceId))
              "/tmp"
            ]
            [
              (sloth.mkdir sloth.appDataDir)
              config.home.homeDirectory
            ]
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
  my.packages.bluetui = app.config.env;

  home.packages = [
    config.my.packages.bluetui
  ];
}
