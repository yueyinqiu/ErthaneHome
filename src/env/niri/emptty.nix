{ config, ... }:
{
  xdg.configFile."emptty-custom-sessions/niri.desktop".text = ''
    Name=Niri
    Exec=${config.my.packages.niri}/bin/niri-session
    Environment=wayland
    DesktopNames=niri
  '';
}
