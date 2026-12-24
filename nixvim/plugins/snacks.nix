{
  plugins.snacks = {
    enable = true;
    settings = {
      bigfile.enabled = true; # 大文件自动禁用高亮等重功能
      indent.enabled = true; # 缩进参考线
      notifier.enabled = true; # 右上角通知
      quickfile.enabled = true; # 加速文件打开
      statuscolumn.enabled = true; # 替代 LazyVim 的 statuscolumn
      words.enabled = true; # 光标下单词引用高亮
      scroll.enabled = true; # 平滑滚动
      # 接管 vim.ui.input, 变成好看的悬浮窗
      input = {
        enabled = true;
        icon = " "; # 输入框左侧图标
        win = {
          style = "input";
          border = "rounded"; # 直角 → 圆角
          title_pos = "center";
          relative = "cursor";
          row = -3;
          col = 0;
          width = 40; # 固定宽度，默认可能太窄
        };
      };

      terminal.enabled = true;

      # 启动页
      dashboard = {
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
    };
  };

  keymaps = [
    # 浮动/底部终端切换（LazyVim 默认 <C-/>）
    {
      mode = [
        "n"
        "t"
      ];
      key = "<C-/>";
      action.__raw = "function() Snacks.terminal() end";
      options.desc = "Terminal (cwd)";
    }
    # Windows 终端里 <C-/> 可能发不出，备用 <C-_>
    {
      mode = [
        "n"
        "t"
      ];
      key = "<C-_>";
      action.__raw = "function() Snacks.terminal() end";
      options.desc = "which_key_ignore";
    }
    # 终端模式下 Esc 退回 normal 模式
    {
      mode = "t";
      key = "<Esc>";
      action = "<C-\\><C-n>";
      options.desc = "Exit Terminal Mode";
    }
  ];
}
