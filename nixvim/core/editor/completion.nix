{
  # 全能补全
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
    };
  };
}
