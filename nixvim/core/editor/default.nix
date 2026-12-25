{ dirContents, ... }: {
  imports = dirContents ./. [ ];

  config = {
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

      # 待办高亮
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
    };
  };
}
