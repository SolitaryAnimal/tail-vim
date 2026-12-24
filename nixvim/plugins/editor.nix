{
  plugins = {
    # 按键提示
    which-key = {
      enable = true;
      settings = {
        preset = "helix";
        spec = [
          {
            __unkeyed-1 = "<leader>f";
            group = "file/find";
          }
          {
            __unkeyed-1 = "<leader>g";
            group = "git";
          }
          {
            __unkeyed-1 = "<leader>s";
            group = "search";
          }
          {
            __unkeyed-1 = "<leader>c";
            group = "code";
          }
          {
            __unkeyed-1 = "<leader>b";
            group = "buffer";
          }
          {
            __unkeyed-1 = "<leader>w";
            group = "windows";
          }
        ];
      };
    };

    # git 状态
    gitsigns = {
      enable = true;
      settings.signs = {
        add.text = "▎";
        change.text = "▎";
        delete.text = "";
      };
    };

    # 代办高亮
    todo-comments.enable = true;

    # 图标
    mini = {
      enable = true;
      mockDevIcons = true;
      modules = {
        pairs = { };
        icons = { };
      };
    };

    # 快速跳转
    flash = {
      enable = true;
      settings = {
        modes.search.enabled = false; # LazyVim 默认不接管 / 搜索
      };
    };
  };

  keymaps = [
    # 快速跳转键位
    {
      mode = [
        "n"
        "x"
        "o"
      ];
      key = "s";
      action.__raw = "function() require('flash').jump() end";
      options.desc = "Flash";
    }
    {
      mode = [
        "n"
        "x"
        "o"
      ];
      key = "S";
      action.__raw = "function() require('flash').treesitter() end";
      options.desc = "Flash Treesitter";
    }
    {
      mode = "o";
      key = "r";
      action.__raw = "function() require('flash').remote() end";
      options.desc = "Remote Flash";
    }
    {
      mode = [
        "o"
        "x"
      ];
      key = "R";
      action.__raw = "function() require('flash').treesitter_search() end";
      options.desc = "Treesitter Search";
    }
  ];
}
