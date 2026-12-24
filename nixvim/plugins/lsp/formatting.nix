{ pkgs, ... }:
{
  plugins.conform-nvim = {
    enable = true;
    settings = {
      default_format_opts = {
        timeout_ms = 3000;
        lsp_format = "fallback"; # 没有 formatter 时退回 LSP 格式化
      };
      format_on_save = {
        timeout_ms = 500;
        lsp_format = "fallback";
      };
      formatters_by_ft = {
        lua = [ "stylua" ];
        sh = [ "shfmt" ];
        "_" = [ "trim_whitespace" ]; # 兜底：去行尾空格
      };
    };
  };

  # formatter 二进制由 nixpkgs 提供
  extraPackages = [
    pkgs.stylua
    pkgs.shfmt
  ];

  keymaps = [
    {
      mode = [
        "n"
        "x"
      ];
      key = "<leader>cf";
      action.__raw = "function() require('conform').format({ lsp_format = 'fallback' }) end";
      options.desc = "Format";
    }
    {
      mode = [
        "n"
        "x"
      ];
      key = "<leader>cF";
      action.__raw = "function() require('conform').format({ formatters = { 'injected' }, timeout_ms = 3000 }) end";
      options.desc = "Format Injected Langs";
    }
  ];
}
