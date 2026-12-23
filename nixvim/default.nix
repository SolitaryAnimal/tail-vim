{ nixvim, system, ... }:
nixvim.lib.evalNixvim {
  inherit system;

  modules = [
    {
      imports = [ ];
    }
    {
      plugins = {
        snacks = {
          enable = true;
          settings = {
            bigfile.enabled = true; # 大文件自动禁用高亮等重功能
            dashboard.enabled = true; # 启动页
            indent.enabled = true; # 缩进参考线
            notifier.enabled = true; # 右上角通知
            quickfile.enabled = true; # 加速文件打开
            statuscolumn.enabled = true; # 替代 LazyVim 的 statuscolumn
            words.enabled = true; # 光标下单词引用高亮
          };
        };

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
            ];
          };
        };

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
            section_separators = {
              left = "";
              right = "";
            }; # 圆角箭头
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
            diagnostics = "nvim_lsp"; # 标签上显示诊断数量
            always_show_bufferline = false;
            separator_style = "slant"; # 斜切分隔符，可选 thin/thick/slant/padded_slant
            offsets = [
              {
                filetype = "neo-tree";
                text = "File Explorer";
                highlight = "Directory";
              }
            ];
          };
        };

        # git标记
        gitsigns = {
          enable = true;
          settings.signs = {
            add.text = "▎";
            change.text = "▎";
            delete.text = "";
          };
        };

        # 语法高亮/缩紧
        treesitter = {
          enable = true;
          settings = {
            highlight.enable = true;
            indent.enable = true;
          };
          # 装全部 parser；或按需用 grammarPackages
          nixvimInjections = true;
        };

        # 自动括号
        mini = {
          enable = true;
          modules.pairs = { };
        };

        # TODO 高亮
        todo-comments.enable = true;

        # 图标
        mini = {
          modules.icons = { };
          mockDevIcons = true;
        };

        noice = {
          enable = true; # 命令行/消息改成浮窗显示（LazyVim 默认装）
          settings = {
            presets = {
              #bottom_search = true; # / 搜索保持在底部
              command_palette = true; # : 命令行和补全合并成居中浮窗
              long_message_to_split = true;
              lsp_doc_border = true;
            };
            cmdline.view = "cmdline_popup"; # 默认就是浮窗
            popupmenu.enabled = false; # 关掉 noice 自带的补全菜单渲染
          };
        };

        # 命令自动补全
        blink-cmp = {
          enable = true;
          settings = {
            keymap.preset = "default";
            completion = {
              menu.auto_show = true;
              ghost_text.enabled = true;
            };
            cmdline = {
              enabled = true;
              completion.menu.auto_show = true; # 输入即弹出，不用 Tab
            };
            sources.default = [
              "lsp"
              "path"
              "snippets"
              "buffer"
            ];
          };
        };

        rainbow-delimiters.enable = true; # 括号彩虹配色

        # 全局搜索
        fzf-lua = {
          enable = true;
          settings = {
            "default-title" = true; # LazyVim 用的 profile
            fzf_colors = true;
            winopts = {
              width = 0.8;
              height = 0.8;
              row = 0.5;
              col = 0.5;
              preview.scrollchars = [
                "┃"
                ""
              ];
            };
            files.cwd_prompt = false;
          };
          keymaps = {
            "<leader>," = {
              action = "buffers";
              options.desc = "Switch Buffer";
            };
            "<leader>/" = {
              action = "live_grep";
              options.desc = "Grep (Root Dir)";
            };
            "<leader>:" = {
              action = "command_history";
              options.desc = "Command History";
            };
            "<leader><space>" = {
              action = "files";
              options.desc = "Find Files";
            };
            "<leader>ff" = {
              action = "files";
              options.desc = "Find Files";
            };
            "<leader>fg" = {
              action = "git_files";
              options.desc = "Find Files (git)";
            };
            "<leader>fr" = {
              action = "oldfiles";
              options.desc = "Recent";
            };
            "<leader>fb" = {
              action = "buffers";
              options.desc = "Buffers";
            };
            "<leader>sg" = {
              action = "live_grep";
              options.desc = "Grep";
            };
            "<leader>sw" = {
              action = "grep_cword";
              options.desc = "Word";
            };
            "<leader>sb" = {
              action = "lines";
              options.desc = "Buffer Lines";
            };
            "<leader>sd" = {
              action = "diagnostics_workspace";
              options.desc = "Diagnostics";
            };
            "<leader>sh" = {
              action = "help_tags";
              options.desc = "Help Pages";
            };
            "<leader>sk" = {
              action = "keymaps";
              options.desc = "Key Maps";
            };
            "<leader>ss" = {
              action = "lsp_document_symbols";
              options.desc = "Goto Symbol";
            };
            "<leader>sR" = {
              action = "resume";
              options.desc = "Resume";
            };
            "<leader>sq" = {
              action = "quickfix";
              options.desc = "Quickfix List";
            };
            "<leader>gc" = {
              action = "git_commits";
              options.desc = "Commits";
            };
            "<leader>gs" = {
              action = "git_status";
              options.desc = "Git Status";
            };
          };
        };

      };

      colorschemes.tokyonight = {
        enable = true;
        settings = {
          style = "night"; # night / storm / moon / day
          transparent = true; # 想要终端背景透出来就设 true
          styles = {
            comments.italic = true;
            keywords.italic = true;
            sidebars = "dark"; # neo-tree 等侧栏用深色
            floats = "dark"; # 浮窗用深色
          };
        };
      };

      globals = {
        mapleader = " ";
        maplocalleader = "\\";
      };

      opts = {
        # 行号
        number = true;
        relativenumber = true;

        # 缩进（LazyVim 默认 2 空格）
        expandtab = true;
        shiftwidth = 2;
        tabstop = 2;
        shiftround = true;
        smartindent = true;

        # 搜索
        ignorecase = true; # 全小写时忽略大小写
        smartcase = true; # 含大写时精确匹配

        # 系统剪贴板
        clipboard = "unnamedplus";

        # 持久撤销
        undofile = true;
        undolevels = 10000;

        # 分屏方向
        splitbelow = true;
        splitright = true;

        # 外观
        termguicolors = true;
        cursorline = true; # 高亮光标行
        signcolumn = "yes";
        wrap = false;
        scrolloff = 4;
        sidescrolloff = 8;
      };

      keymaps = [
        {
          mode = "n";
          key = "<leader>qq";
          action = "<cmd>qa<cr>";
          options.desc = "Quit All";
        }
      ];
    }
  ];
}
