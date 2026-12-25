{ dirContents, ... }: {
  imports = dirContents ./. [ ];

  config = {
    # 主题
    colorschemes.tokyonight = {
      enable = true;
      settings = {
        style = "night";
        transparent = true;
        styles = {
          comments.italic = true;
          keywords.italic = true;
          sidebars = "transparent";
          floats = "transparent";
        };
      };
    };

    plugins = {

      # buffer 标签栏
      bufferline = {
        enable = true;
        settings.options = {
          diagnostics = "nvim_lsp";
          always_show_bufferline = false;
          # separator_style = "slope";
          offsets = [
            {
              filetype = "neo-tree";
              text = "File Explorer";
              highlight = "Directory";
            }
          ];
          hover = {
            enabled = true;
            reveal = [ "close" ];
          };
        };
      };

      # 命令行/消息改成浮窗显示
      noice = {
        enable = true;
        settings = {
          presets = {
            command_palette = true;
            long_message_to_split = true;
            lsp_doc_border = true;
          };
          cmdline.view = "cmdline_popup";
          popupmenu.enabled = false;
        };
      };

      # 彩虹括号
      rainbow-delimiters.enable = true;
    };
  };
}
