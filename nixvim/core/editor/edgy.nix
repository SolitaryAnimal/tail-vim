{
  # edgy 预先定义多个边缘区域, 当窗口出现后按照规则接管将其放入指定区域, 保证布局的固定性
  plugins.edgy = {
    enable = true;
    settings = {
      animate.enabled = false;
      left = [
        {
          ft = "neo-tree";
          title = "Neo-Tree";
          size = {
            width = 30;
          };
        }
      ];
      bottom = [
        {
          ft = "snacks_terminal";
          title = "Terminal";
          size = {
            height = 0.3;
          };
          filter.__raw = ''
            function(buf, win)  
              return vim.api.nvim_win_get_config(win).relative == ""  
            end  
          '';
        }
        {
          ft = "trouble";
          title = "Trouble";
        }
        {
          ft = "qf";
          title = "QuickFix";
        }
      ];
      right = [ ];
      top = [ ];
    };
  };
}
