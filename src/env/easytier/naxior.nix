{ config, pkgs, ... }:
let
  tomlFmt = pkgs.formats.toml { };

  toml = tomlFmt.generate "easytier-naxior.toml" {
    dhcp = true;
    listeners = [ ];
    tcp_whitelist = [ ];
    udp_whitelist = [ ];

    port_forward = [
      # naxior-tongji-proxy
      {
        bind_addr = "127.0.0.1:25820";
        dst_addr = "10.126.127.1:58657";
        proto = "tcp";
      }
      # pjlab
      {
        bind_addr = "127.0.0.1:45200";
        dst_addr = "10.126.127.1:18906";
        proto = "tcp";
      }
      # windows
      {
        bind_addr = "127.0.0.1:15157";
        dst_addr = "10.126.127.1:25442";
        proto = "tcp";
      }
      # qwen4-35b-a3b
      {
        bind_addr = "127.0.0.1:65210";
        dst_addr = "10.126.127.1:30094";
        proto = "tcp";
      }
    ];

    network_identity.network_name = "8ee862a3-8146-470b-9dba-242bfbb85b51";

    flags = {
      no_tun = true;
      use_smoltcp = true;
      enable_quic_proxy = true;
    };
  };
in
{
  home-manager-easytier.instances.naxior = {
    rpcPort = 23882;
    extraArgs = [
      "-c"
      "${toml}"
    ];
    environmentFiles = [
      "${config.xdg.configHome}/easytier/naxior/env"
    ];
  };

  xdg.configFile."easytier/naxior/env.example".text = ''
    ET_NETWORK_SECRET="xxxxxx"
    ET_PEERS="p1,p2,p3"
  '';
}
