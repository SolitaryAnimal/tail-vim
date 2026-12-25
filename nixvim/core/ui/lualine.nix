{
  plugins = {
    # 为 lualine 提供面包屑
    navic = {
      enable = true;
      settings = {
        lsp.auto_attach = true;
        highlight = true;
        separator = " > ";
        depth_limit = 5;
      };
    };

    lualine = {
      enable = true;
      settings = {
        options = {
          theme = "auto";
          globalstatus = true;
          # component_separators = {
          #   left = "";
          #   right = "";
          # };
          # 圆角箭头
          # section_separators = {
          #   left = "";
          #   right = "";
          # };
          disabled_filetypes.statusline = [
            "dashboard"
            "snacks_dashboard"
            "neo-tree"
          ];
        };

        sections = {
          # 最左：模式
          lualine_a = [ "mode" ];

          # git 分支
          lualine_b = [ "branch" ];

          # 中间：诊断 + 文件类型图标 + 文件名
          lualine_c = [
            # 项目根目录名（替代 LazyVim.lualine.root_dir()）
            {
              __unkeyed-1.__raw = ''
                function()  
                  return "" .. vim.fn.fnamemodify(vim.fn.getcwd(), ":t")  
                end  
              '';
            }
            {
              __unkeyed-1 = "diagnostics";
              symbols = {
                error = " ";
                warn = " ";
                info = " ";
                hint = "󰌵 ";
              };
            }
            {
              __unkeyed-1 = "filetype";
              icon_only = true;
              separator = "";
              padding = {
                left = 1;
                right = 0;
              };
            }
            # 相对路径（替代 pretty_path 的简化版）
            {
              __unkeyed-1 = "filename";
              path = 1; # 相对 cwd 的路径
              symbols = {
                modified = " ●";
                readonly = " ";
                unnamed = "[No Name]";
              };
            }
            {
              __unkeyed-1.__raw = ''
                function()  
                  if package.loaded["nvim-navic"] and require("nvim-navic").is_available() then  
                    return require("nvim-navic").get_location()  
                  end  
                  return ""  
                end  
              '';
            }
          ];

          lualine_x = [
            # noice 命令回显（:命令输入时显示）
            {
              __unkeyed-1.__raw = ''
                function() return require("noice").api.status.command.get() end  
              '';
              cond.__raw = ''
                function() return package.loaded["noice"] and require("noice").api.status.command.has() end  
              '';
            }
            # noice 模式状态（录制宏 recording @q 等）
            {
              __unkeyed-1.__raw = ''
                function() return require("noice").api.status.mode.get() end  
              '';
              cond.__raw = ''
                function() return package.loaded["noice"] and require("noice").api.status.mode.has() end  
              '';
            }
            # git diff 统计
            {
              __unkeyed-1 = "diff";
              symbols = {
                added = " ";
                modified = " ";
                removed = " ";
              };
            }
          ];

          # 进度 + 行列
          lualine_y = [
            {
              __unkeyed-1 = "progress";
              separator = " ";
              padding = {
                left = 1;
                right = 0;
              };
            }
            {
              __unkeyed-1 = "location";
              padding = {
                left = 0;
                right = 1;
              };
            }
          ];

          # 最右：LSP 状态
          lualine_z = [
            {
              __unkeyed-1.__raw = ''
                function()  
                  local names = {}  
                  for _, c in pairs(vim.lsp.get_clients({ bufnr = 0 })) do  
                    table.insert(names, c.name)  
                  end  
                  if #names == 0 then return "" end  
                  return " " .. table.concat(names, ",")  
                end  
              '';
            }
          ];
        };
      };
    };
  };
}
