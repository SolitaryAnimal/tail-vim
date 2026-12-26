{ pkgs, ... }:
{
  extraPackages = [
    pkgs.ripgrep
    pkgs.fd
  ]; # live_grep / files 依赖

  extraFiles."lua/utils/root.lua".text = ''
    local M = {}  

    -- 简化版 root 探测：优先 LSP workspace/root_dir，否则向上找 .git，否则用 cwd  
    function M.get_root()  
      local buf = vim.api.nvim_get_current_buf()  
      for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf })) do  
        if client.root_dir then  
          return client.root_dir  
        end  
      end  
      local path = vim.api.nvim_buf_get_name(buf)  
      local git_dir = vim.fs.find(".git", { path = path, upward = true })[1]  
      if git_dir then  
        return vim.fs.dirname(git_dir)  
      end  
      return vim.uv.cwd()  
    end  

    return M  
  '';

  plugins.fzf-lua = {
    enable = true;
    settings = {
      "default-title" = true;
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

      # find
      "<leader>ff" = {
        action = "files";
        settings.cwd.__raw = ''require("utils.root").get_root()'';
        options.desc = "Find Files (Root Dir)";
      };
      "<leader>fF" = {
        action = "files";
        options.desc = "Find Files (cwd)";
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
      "<leader>fB" = {
        action = "buffers";
        options.desc = "Buffers (all)";
      };

      # search
      "<leader>s\"" = {
        action = "registers";
        options.desc = "Registers";
      };
      "<leader>s/" = {
        action = "search_history";
        options.desc = "Search History";
      };
      "<leader>sa" = {
        action = "autocmds";
        options.desc = "Auto Commands";
      };
      "<leader>sb" = {
        action = "lines";
        options.desc = "Buffer Lines";
      };
      "<leader>sc" = {
        action = "command_history";
        options.desc = "Command History";
      };
      "<leader>sC" = {
        action = "commands";
        options.desc = "Commands";
      };
      "<leader>sd" = {
        action = "diagnostics_workspace";
        options.desc = "Diagnostics";
      };
      "<leader>sD" = {
        action = "diagnostics_document";
        options.desc = "Buffer Diagnostics";
      };
      "<leader>sg" = {
        action = "live_grep";
        settings.cwd.__raw = ''require("utils.root").get_root()'';
        options.desc = "Grep (Root Dir)";
      };
      "<leader>sh" = {
        action = "help_tags";
        options.desc = "Help Pages";
      };
      "<leader>sH" = {
        action = "highlights";
        options.desc = "Search Highlight Groups";
      };

      # Jumplist 查找
      "<leader>sj" = {
        action = "jumps";
        options.desc = "Jumplist";
      };

      "<leader>sk" = {
        action = "keymaps";
        options.desc = "Key Maps";
      };
      "<leader>sl" = {
        action = "loclist";
        options.desc = "Location List";
      };
      "<leader>sM" = {
        action = "man_pages";
        options.desc = "Man Pages";
      };
      "<leader>sm" = {
        action = "marks";
        options.desc = "Jump to Mark";
      };
      "<leader>sR" = {
        action = "resume";
        options.desc = "Resume";
      };
      "<leader>sq" = {
        action = "quickfix";
        options.desc = "Quickfix List";
      };
      "<leader>sw" = {
        action = "grep_cword";
        settings.cwd.__raw = ''require("utils.root").get_root()'';
        options.desc = "Word (Root Dir)";
      };
      "<leader>sW" = {
        action = "grep_cword";
        options.desc = "Word (cwd)";
      };

      "<leader>ss" = {
        action = "lsp_document_symbols";
        options.desc = "Goto Symbol";
      };
      "<leader>sS" = {
        action = "lsp_live_workspace_symbols";
        options.desc = "Goto Symbol (Workspace)";
      };

      # git
      "<leader>gc" = {
        action = "git_commits";
        options.desc = "Commits";
      };
      "<leader>gd" = {
        action = "git_diff";
        options.desc = "Git Diff (files)";
      };
      "<leader>gs" = {
        action = "git_status";
        options.desc = "Git Status";
      };
      "<leader>gS" = {
        action = "git_stash";
        options.desc = "Git Stash";
      };

      # colorscheme preview
      "<leader>uC" = {
        action = "colorschemes";
        options.desc = "Colorscheme with Preview";
      };
    };
  };
}
