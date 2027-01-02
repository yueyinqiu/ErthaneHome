{ config, pkgs, ... }:
let
  tomlFmt = pkgs.formats.toml { };

  toml = tomlFmt.generate "easytier-tongji-proxy.toml" {
    dhcp = true;
    listeners = [ ];

    port_forward = [
      {
        bind_addr = "127.0.0.1:21890";
        dst_addr = "10.236.127.1:46987";
        proto = "tcp";
      }
    ];

    network_identity.network_name = "e0ce884a-6dc4-4615-baf4-fbf233686b1e";

    flags = {
      no_tun = true;
      use_smoltcp = true;
      enable_quic_proxy = true;
    };

    acl.acl_v1.chains = [
      {
        name = "block_all_inbound";
        chain_type = 1;
        description = "";
        enabled = true;
        rules = [ ];
        default_action = 2;
      }
    ];
  };
in
{
  home-manager-easytier.instances.tongji-proxy = {
    rpcPort = 49328;
    extraArgs = [
      "-c"
      "${toml}"
    ];
    environmentFiles = [
      "${config.xdg.configHome}/easytier/tongji-proxy/env"
    ];
  };

  xdg.configFile."easytier/tongji-proxy/env.example".text = ''
    ET_NETWORK_SECRET="xxxxxx"
    ET_PEERS="p1,p2,p3"
  '';
}
