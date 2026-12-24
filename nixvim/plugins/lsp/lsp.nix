{ pkgs, ... }:
{
  extraConfigLua = ''
    vim.diagnostic.config({
      virtual_text = {
        spacing = 4,
        source = "if_many",
        prefix = "●",
      },
      severity_sort = true,
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = "",
          [vim.diagnostic.severity.WARN] = "",
          [vim.diagnostic.severity.HINT] = "",
          [vim.diagnostic.severity.INFO] = "",
        },
      },
    })
  '';

  plugins.lsp = {
    enable = true;

    servers = {
      lua_ls = {
        enable = true;
        settings.Lua = {
          diagnostics.globals = [ "vim" ];
          workspace.checkThirdParty = false;
        };
      };
    };

    # LazyVim 风格的 LSP 快捷键（attach 到 buffer 后生效）
    keymaps = {
      lspBuf = {
        gd = "definition";
        gD = "declaration";
        gi = "implementation";
        gt = "type_definition";
        K = "hover";
        "<leader>ca" = "code_action";
        "<leader>cr" = "rename";
      };
      extra = [
        {
          key = "gr";
          action.__raw = "function() require('fzf-lua').lsp_references() end";
          options.desc = "References";
        }
        {
          key = "gI";
          action.__raw = "function() require('fzf-lua').lsp_implementations() end";
          options.desc = "Goto Implementation";
        }
        {
          key = "gy";
          action.__raw = "function() require('fzf-lua').lsp_typedefs() end";
          options.desc = "Goto T[y]pe Definition";
        }
        {
          key = "<leader>cd";
          action.__raw = "vim.diagnostic.open_float";
          options.desc = "Line Diagnostics";
        }
        {
          key = "]d";
          action.__raw = "function() vim.diagnostic.jump({count=1}) end";
          options.desc = "Next Diagnostic";
        }
        {
          key = "[d";
          action.__raw = "function() vim.diagnostic.jump({count=-1}) end";
          options.desc = "Prev Diagnostic";
        }
      ];
    };
  };
}
