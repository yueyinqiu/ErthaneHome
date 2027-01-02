{ ... }: {
  programs.snavi.cheats = {
    "bluetui-bluetui" = {
      src = ./cheats;
      entry = "bluetui.json";
    };
  };
}
