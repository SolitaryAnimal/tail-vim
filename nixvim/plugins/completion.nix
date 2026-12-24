{
  # 命令补全
  plugins.blink-cmp = {
    enable = true;
    settings = {
      keymap.preset = "default";
      completion = {
        menu.auto_show = true;
        ghost_text.enabled = true;
      };
      cmdline = {
        enabled = true;
        completion.menu.auto_show = true;
      };
      sources.default = [
        "lsp"
        "path"
        "snippets"
        "buffer"
      ];

      keymap = {
        "<Tab>" = [
          "select_next"
          "fallback"
        ];
        "<S-Tab>" = [
          "select_prev"
          "fallback"
        ];
        "<CR>" = [
          "accept"
          "fallback"
        ];
      };
    };
  };
}
