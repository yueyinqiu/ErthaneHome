{
  config,
  nixpak,
  pkgs,
  ...
}:
let
  app = config.my.lib.mkNixPak {
    config =
      { sloth, ... }:
      {
        imports = [ nixpak.nixpakModules.network ];

        app.package = pkgs.pi-coding-agent;
        app.binPath = "bin/pi";

        dbus.enable = false;

        bubblewrap = {
          sharePgid = true;

          tmpfs = [ "/etc/ssh" ];

          bind.dev = [ "/dev/kvm" ];

          bind.rw = [
            [ (sloth.mkdir (sloth.concat' "/tmp/nixpak-" sloth.instanceId)) "/tmp" ]
            [
              (sloth.mkdir sloth.appDataDir)
              config.home.homeDirectory
            ]
            config.my.paths.s
            "${config.home.homeDirectory}/.pi/agent"
          ];

          bind.ro = [
            "/nix"
            "/usr"
            "/etc"
            "/bin"

            "/run/wrappers/bin"
            "/run/current-system/sw/bin"
            "${config.home.homeDirectory}/.nix-profile/bin"
            
            "${config.home.homeDirectory}/.ssh"
            "${config.xdg.configHome}/git"
            "${config.xdg.configHome}/nix"
          ];

          env = {
            PI_CLIPBOARD_OSC52 = "1";
            TMPDIR = "/tmp";
          };
        };
      };
  };
in
{
  my.packages.pi-coding-agent = app.config.env;

  programs.pi-coding-agent = {
    enable = true;
    package = config.my.packages.pi-coding-agent;
  };
}