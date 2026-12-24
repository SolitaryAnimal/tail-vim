{
  plugins.snacks = {
    enable = true;
    settings = {
      bigfile.enabled = true; # 大文件自动禁用高亮等重功能
      dashboard.enabled = true; # 启动页
      indent.enabled = true; # 缩进参考线
      notifier.enabled = true; # 右上角通知
      quickfile.enabled = true; # 加速文件打开
      statuscolumn.enabled = true; # 替代 LazyVim 的 statuscolumn
      words.enabled = true; # 光标下单词引用高亮
      terminal.enable = true;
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
