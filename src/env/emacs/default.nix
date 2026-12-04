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

  emacs = config.my.lib.mkNixPak {
    config =
      { sloth, ... }:
      {
        imports = [
          nixpak.nixpakModules.gui-base
          nixpak.nixpakModules.network
        ];
        app.package = emacsPkgs.emacsWithPackages (epkgs: [
          emacsConfig
          epkgs.magit
          epkgs.vertico
          epkgs.consult
        ]);
        app.binPath = "bin/emacs";

        bubblewrap = {
          sharePgid = true;

          tmpfs = [ "/etc/ssh" ];

          env = {
            TMPDIR = "/tmp";
          };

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
