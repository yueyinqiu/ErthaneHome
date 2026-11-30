{ ... }: {
  programs.snavi.cheats = {
    "gamescope-borderless" = {
      src = ./cheats;
      entry = "borderless.json";
    };
  };
}