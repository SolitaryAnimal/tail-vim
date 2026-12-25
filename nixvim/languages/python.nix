{ pkgs, ... }:
{
  plugins.lsp.servers = {
    # 类型检查 + 补全 + 跳转（basedpyright 是 pyright 的开源增强版）
    basedpyright = {
      enable = true;
      settings.basedpyright = {
        analysis = {
          typeCheckingMode = "standard"; # off | basic | standard | strict
          autoSearchPaths = true;
          useLibraryCodeForTypes = true;
          diagnosticMode = "openFilesOnly"; # 只检查打开的文件，大项目更快
        };
      };
    };

    # ruff：lint + import 排序 + 格式化（极快，Rust 写的）
    ruff = {
      enable = true;
      # ruff 的 hover 和 basedpyright 重复，关掉它的 hover
      onAttach.function = ''
        client.server_capabilities.hoverProvider = false  
      '';
    };
  };

  # 格式化交给 ruff（替代 black + isort）
  plugins.conform-nvim.settings = {
    formatters_by_ft.python = [
      "ruff_format"
      "ruff_organize_imports"
    ];
  };

  # lint 已由 ruff LSP 覆盖，nvim-lint 不需要再配
}
