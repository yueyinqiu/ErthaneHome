{
  config,
  nixpak,
  pkgs,
  ...
}:
let
  emacsPkgs = pkgs.emacsPackagesFor pkgs.emacs-pgtk;

  emacsConfig = emacsPkgs.trivialBuild {
    pname = "default";
    version = "0.1.0";
    src = pkgs.writeText "default.el" (builtins.readFile ./init.el);
  };

  emacsWithConfig = emacsPkgs.emacsWithPackages (_: [ emacsConfig ]);

  emacs = config.my.lib.mkNixPak {
    config =
      { sloth, ... }:
      {
        imports = [
          nixpak.nixpakModules.gui-base
          nixpak.nixpakModules.network
        ];

        flatpak.appId = "org.gnu.Emacs";

        app.package = emacsWithConfig;
        app.binPath = "bin/emacs";

        bubblewrap = {
          tmpfs = [ "/etc/ssh" ];

          env = {
            BROWSER = "gio open";
            TMPDIR = "/tmp";
          };

          bind.rw = [
            [ (sloth.mkdir (sloth.concat' "/tmp/nixpak-" sloth.instanceId)) "/tmp" ]
            [
              (sloth.mkdir sloth.appDataDir)
              config.home.homeDirectory
            ]
            (sloth.mkdir (sloth.concat' sloth.xdgConfigHome "/emacs"))
            config.my.paths.s
          ];

          bind.ro = [
            "/etc"
            "/usr"
            "/bin"
            "/nix"
            "/run/current-system"
            "${config.home.homeDirectory}/.nix-profile"
            "${config.home.homeDirectory}/.ssh"
            "${config.xdg.configHome}/git"
            (sloth.envOr "SSH_AUTH_SOCK" "/dev/null")
          ];
        };
      };
  };
in
{
  my.packages.emacs = emacs.config.env;

  home.packages = [
    config.my.packages.emacs
  ];
}