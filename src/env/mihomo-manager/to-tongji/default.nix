{
  config,
  lib,
  tj-tunnel,
  ...
}:
{
  home-manager-mihomo-manager.instances.to-tongji = {
    port = 11410;
    configuration = ./config;
  };

  systemd.user.services.tj-tunnel = {
    Unit = {
      Description = "TJ Tunnel — Tongji campus VPN as a SOCKS5 gateway";
    };
    Service = {
      EnvironmentFile = "${config.xdg.configHome}/home-manager-mihomo-manager/to-tongji/tj-tunnel.env";
      ExecStart = lib.hm.strings.escapeSystemdExecArgs [
        "${tj-tunnel.tj-tunnel}/bin/tj-tunnel"
        "-listen"
        "127.0.0.1:58343"
        "-udp-listen"
        "127.0.0.1:58343"
      ];
      Restart = "on-failure";
    };
  };
}
