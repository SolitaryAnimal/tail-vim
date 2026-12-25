{
  # 启动页
  plugins.snacks.settings.dashboard = {
    enabled = true;
    width = 60;
    preset = {
      # 顶部 ASCII logo
      header = ''
        ███╗   ██╗██╗██╗  ██╗██╗   ██╗██╗███╗   ███╗  
        ████╗  ██║██║╚██╗██╔╝██║   ██║██║████╗ ████║  
        ██╔██╗ ██║██║ ╚███╔╝ ██║   ██║██║██╔████╔██║  
        ██║╚██╗██║██║ ██╔██╗ ╚██╗ ██╔╝██║██║╚██╔╝██║  
        ██║ ╚████║██║██╔╝ ██╗ ╚████╔╝ ██║██║ ╚═╝ ██║  
        ╚═╝  ╚═══╝╚═╝╚═╝  ╚═╝  ╚═══╝  ╚═╝╚═╝     ╚═╝  
      '';
      # 中间的快捷按钮（LazyVim 同款布局）
      keys = [
        {
          icon = " ";
          key = "f";
          desc = "Find File";
          action = ":lua Snacks.dashboard.pick('files')";
        }
        {
          icon = " ";
          key = "n";
          desc = "New File";
          action = ":ene | startinsert";
        }
        {
          icon = " ";
          key = "g";
          desc = "Find Text";
          action = ":lua Snacks.dashboard.pick('live_grep')";
        }
        {
          icon = " ";
          key = "r";
          desc = "Recent Files";
          action = ":lua Snacks.dashboard.pick('oldfiles')";
        }
        {
          icon = " ";
          key = "c";
          desc = "Config";
          action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})";
        }
        {
          icon = " ";
          key = "s";
          desc = "Restore Session";
          section = "session";
        }
        {
          icon = "󰒲 ";
          key = "l";
          desc = "Lazy";
          action = ":Lazy";
          enabled = false;
        } # 没有 lazy.nvim，禁用
        {
          icon = " ";
          key = "q";
          desc = "Quit";
          action = ":qa";
        }
      ];
    };
    sections = [
      { section = "header"; }
      {
        section = "keys";
        gap = 1;
        padding = 1;
      }
      # { section = "startup"; } # 底部显示启动耗时
    ];

  };
}
