{ pkgs, ... }:
{
  plugins = {
    lsp.servers = {
      # nixd：功能更强（flake 感知、options 补全），需要更多配置
      nixd = {
        enable = true;
        settings.nixd = {
          formatting.command = [ "nixfmt" ]; # 用 nixfmt 格式化
          nixpkgs.expr = "import <nixpkgs> { }";
          # options = {
          #   nixos.expr = "(builtins.getFlake \"/path/to/your/flake\").nixosConfigurations.HOSTNAME.options";
          #   home-manager.expr = "(builtins.getFlake \"/path/to/your/flake\").homeConfigurations.USERNAME.options";
          # };
          diagnostic.suppress = [ "sema-escaping-with" ];
        };
      };
    };

    # 格式化
    conform-nvim.settings.formatters_by_ft = {
      nix = [ "nixfmt" ]; # 或 "alejandra"，二选一
    };

    # linting
    # statix: 反模式检查; deadnix: 死代码
    lint.lintersByFt.nix = [
      "statix"
      "deadnix"
    ];
  };

  extraPackages = with pkgs; [
    # 格式化器, 官方 RFC 风格（nixpkgs-fmt / alejandra 也可）
    nixfmt-rfc-style
    # lint
    statix
    deadnix
  ];
}
