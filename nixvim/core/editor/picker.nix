{ pkgs, ... }:
{
  extraPackages = [
    pkgs.ripgrep
    pkgs.fd
  ]; # live_grep / files 依赖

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
}
