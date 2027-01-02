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

    peer = [
      # https://ruixuan.online/uptime/easytier
      { uri = "udp://us01.225284.xyz:11010"; }
      { uri = "tcp://easytier.weiai.org.cn:11010"; }
      { uri = "txt://net.qicwken.top"; }
      { uri = "udp://et.basd1.de:11010"; }
      { uri = "wss://bja-etpbc.teleseon.cn"; }
      { uri = "wss://et.w0m.top"; }
      { uri = "tcp://225284.xyz:11010"; }
      { uri = "wss://et.南梁.com"; }
      { uri = "tcp://183.230.36.171:11010"; }
      { uri = "tcp://et-cn-02.kivotos.online:11010"; }
      { uri = "tcp://et.sumnight.top:11010"; }
      { uri = "tcp://et1.fuis.top:11010"; }
      { uri = "tcp://net.vpspersonxu.xyz:11010"; }
      { uri = "wss://et.chinokou.cn"; }
      # https://et-public.lctn.top/
      { uri = "wss://et-pub.lctn.top"; }
    ];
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
  '';
}
