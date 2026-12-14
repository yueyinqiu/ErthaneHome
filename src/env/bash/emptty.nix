{ config, ... }:
{
  xdg.configFile."emptty-custom-sessions/bash.desktop".text = ''
    Name=Bash
    Exec=${config.my.packages.bash}/bin/bash --login
    Environment=wayland
  '';
}
