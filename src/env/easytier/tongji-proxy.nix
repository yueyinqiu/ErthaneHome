{
  config,
  pkgs,
  ...
}:
let
  toml = pkgs.writeText "easytier-tongji-proxy.toml" ''
    dhcp = true
    listeners = []

    [[port_forward]]
    bind_addr = "127.0.0.1:21890"
    dst_addr = "10.236.127.1:46987"
    proto = "tcp"

    [flags]
    no_tun = true
    use_smoltcp = true
    enable_quic_proxy = true

    [[acl.acl_v1.chains]]
    name = "block_all_inbound"
    chain_type = 1
    description = ""
    enabled = true
    rules = []
    default_action = 2

    [network_identity]
    network_name = "e0ce884a-6dc4-4615-baf4-fbf233686b1e"

    # https://ruixuan.online/uptime/easytier
    [[peer]]
    uri = "udp://us01.225284.xyz:11010"

    [[peer]]
    uri = "tcp://easytier.weiai.org.cn:11010"

    [[peer]]
    uri = "txt://net.qicwken.top"

    [[peer]]
    uri = "udp://et.basd1.de:11010"

    [[peer]]
    uri = "wss://bja-etpbc.teleseon.cn"

    [[peer]]
    uri = "wss://et.w0m.top"

    [[peer]]
    uri = "tcp://225284.xyz:11010"

    [[peer]]
    uri = "wss://et.南梁.com"

    [[peer]]
    uri = "tcp://183.230.36.171:11010"

    [[peer]]
    uri = "tcp://et-cn-02.kivotos.online:11010"

    [[peer]]
    uri = "tcp://et.sumnight.top:11010"

    [[peer]]
    uri = "tcp://et1.fuis.top:11010"

    [[peer]]
    uri = "tcp://net.vpspersonxu.xyz:11010"

    [[peer]]
    uri = "wss://et.chinokou.cn"

    # https://et-public.lctn.top/
    [[peer]]
    uri = "wss://et-pub.lctn.top"
  '';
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
  '';
}
