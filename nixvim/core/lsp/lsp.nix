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
        gd = "definition"; # Goto Definition
        gD = "declaration"; # Goto Declaration
        K = "hover"; # Hover
        gK = "signature_help"; # Signature Help (对应 LazyVim 的 gK)
        "<leader>ca" = "code_action";
        "<leader>cr" = "rename";
        # 去掉了 gi / gt，统一只用 gI / gy（见 extra），避免同一功能被两套键位+两套后端重复覆盖
      };

      extra = [
        {
          key = "gr";
          action.__raw = "function() require('fzf-lua').lsp_references() end";
          options = {
            desc = "References";
            nowait = true;
          };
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

        # --- 插入模式下的签名帮助，对应 LazyVim 的 <c-k> ---
        {
          key = "<c-k>";
          mode = "i";
          action.__raw = "function() vim.lsp.buf.signature_help() end";
          options.desc = "Signature Help";
        }

        # --- 代码相关：source action / organize imports / codelens ---
        {
          key = "<leader>cA";
          action.__raw = "function() require('lazyvim.util.lsp') end";
          options.desc = "Source Action";
        }
        {
          key = "<leader>co";
          action.__raw = "function() vim.lsp.buf.code_action({ context = { only = { 'source.organizeImports' } }, apply = true }) end";
          options.desc = "Organize Imports";
        }
        {
          key = "<leader>cc";
          mode = [
            "n"
            "x"
          ];
          action.__raw = "vim.lsp.codelens.run";
          options.desc = "Run Codelens";
        }
        {
          key = "<leader>cC";
          action.__raw = "vim.lsp.codelens.refresh";
          options.desc = "Refresh & Display Codelens";
        }

        # --- 诊断：补全 severity 专属跳转，并加入 count/float 行为，对齐 LazyVim ---
        {
          key = "<leader>cd";
          action.__raw = "vim.diagnostic.open_float";
          options.desc = "Line Diagnostics";
        }
        {
          key = "]d";
          action.__raw = "function() vim.diagnostic.jump({ count = vim.v.count1, float = true }) end";
          options.desc = "Next Diagnostic";
        }
        {
          key = "[d";
          action.__raw = "function() vim.diagnostic.jump({ count = -vim.v.count1, float = true }) end";
          options.desc = "Prev Diagnostic";
        }
        {
          key = "]e";
          action.__raw = "function() vim.diagnostic.jump({ count = vim.v.count1, severity = vim.diagnostic.severity.ERROR, float = true }) end";
          options.desc = "Next Error";
        }
        {
          key = "[e";
          action.__raw = "function() vim.diagnostic.jump({ count = -vim.v.count1, severity = vim.diagnostic.severity.ERROR, float = true }) end";
          options.desc = "Prev Error";
        }
        {
          key = "]w";
          action.__raw = "function() vim.diagnostic.jump({ count = vim.v.count1, severity = vim.diagnostic.severity.WARN, float = true }) end";
          options.desc = "Next Warning";
        }
        {
          key = "[w";
          action.__raw = "function() vim.diagnostic.jump({ count = -vim.v.count1, severity = vim.diagnostic.severity.WARN, float = true }) end";
          options.desc = "Prev Warning";
        }
      ];
    };
  };
}
