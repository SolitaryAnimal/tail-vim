{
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
    # 底部状态栏
    lualine = {
      enable = true;
      settings.options = {
        theme = "auto";
        globalstatus = true;
        component_separators = {
          left = "";
          right = "";
        };
        # 圆角箭头
        section_separators = {
          left = "";
          right = "";
        };
        disabled_filetypes.statusline = [
          "dashboard"
          "snacks_dashboard"
        ];
      };
    };

    # buffer 标签栏
    bufferline = {
      enable = true;
      settings.options = {
        diagnostics = "nvim_lsp";
        always_show_bufferline = false;
        separator_style = "slant";
        offsets = [
          {
            filetype = "neo-tree";
            text = "File Explorer";
            highlight = "Directory";
          }
        ];
      };
    };

    # 命令行/消息改成浮窗显示（LazyVim 默认装）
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
}
