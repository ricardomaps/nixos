{
  programs.ghostty = {
    enable = true;
    settings = {
      theme = "Gruvbox Material Dark";
      font-size = 15;
      font-family = "OpenMono Nerd";
      font-feature = [
        "-calt"
      ];
      copy-on-select = "clipboard";
      command = "nu";
      keybind = [
        "shift+up=scroll_page_lines:-1"
        "shift+down=scroll_page_lines:1"
      ];
    };
  };
}
