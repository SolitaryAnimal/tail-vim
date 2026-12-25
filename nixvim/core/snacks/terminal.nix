{
  plugins.snacks = {
    settings.terminal.enabled = true;
  };

  keymaps = [
    # 浮动/底部终端切换（LazyVim 默认 <C-/>）
    {
      mode = [
        "n"
        "t"
      ];
      key = "<C-/>";
      action.__raw = ''
        function()
          Snacks.terminal(nil, {
            win = {
              postion = "float";
              border = "rounded";
              width = 0.85;
              height = 0.85;
            };
          })
        end
      '';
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
