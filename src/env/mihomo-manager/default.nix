{ config, ... }: {
  my.packages.mihomo-tui = config.home-manager-mihomo-manager.mihomo-tui.package;
  home-manager-mihomo-manager.enable = true;
}
