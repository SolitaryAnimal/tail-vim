{
  plugins.neo-tree = {
    enable = true;
    settings = {
      sources = [
        "filesystem"
        "buffers"
        "git_status"
      ];
      filesystem = {
        bind_to_cwd = false;
        follow_current_file.enabled = true; # 树自动定位到当前文件
        use_libuv_file_watcher = true; # 文件变化自动刷新
      };
      window.mappings = {
        l = "open";
        h = "close_node";
        "<space>" = "none"; # 空格留给 leader
        P = {
          command = "toggle_preview";
          config.use_float = false;
        };
      };
      use_popups_for_input = false; # 改用 vim.ui.input → snacks.input 生效

      default_component_configs = {
        # 缩进线与展开箭头
        indent = {
          with_expanders = true; # 目录前的展开箭头
          expander_collapsed = "";
          expander_expanded = "";
          expander_highlight = "NeoTreeExpander";
        };

        # git 状态符号
        git_status = {
          symbols = {
            unstaged = "󰄱";
            staged = "󰱒";
          };
        };
      };

      # 所有 nui 弹窗的边框样式（filter、新建文件确认等）
      popup_border_style = "rounded"; # "single" | "double" | "rounded" | "solid" | "shadow" | "NC"

      # filter 弹窗的专属样式
      popup = {
        size = {
          height = "50%";
          width = "50%";
        };
        position = "50%"; # 屏幕居中；也可 "30%" 偏上
        border = {
          style = "rounded";
          text = {
            top = " Filter "; # 边框上的标题
            top_align = "center";
          };
        };
        win_options = {
          winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder";
        };
      };
    };
  };

  keymaps = [
    {
      mode = "n";
      key = "<leader>e";
      action = "<cmd>Neotree toggle<cr>";
      options.desc = "Explorer NeoTree";
    }
    {
      mode = "n";
      key = "<leader>ge";
      action = "<cmd>Neotree git_status toggle<cr>";
      options.desc = "Git Explorer";
    }
    {
      mode = "n";
      key = "<leader>be";
      action = "<cmd>Neotree buffers toggle<cr>";
      options.desc = "Buffer Explorer";
    }
  ];
}
