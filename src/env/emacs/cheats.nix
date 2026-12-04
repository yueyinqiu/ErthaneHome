{ ... }: {
  programs.snavi.cheats = {
    "emacs-edit" = {
      src = ./cheats;
      entry = "edit.json";
    };
  };
}