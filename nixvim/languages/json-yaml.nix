{ pkgs, ... }:
{
  plugins.lsp.servers = {
    # YAML
    yamlls = {
      enable = true;
      settings.yaml = {
        # 关键：接入 SchemaStore，自动识别常见 yaml 文件
        schemaStore = {
          enable = false; # 关掉内置版（旧），用下面的插件版
          url = "";
        };
        schemas.__raw = "require('schemastore').yaml.schemas()";
        validate = true;
        completion = true;
        hover = true;
        format.enable = false; # 格式化交给 conform
        # k8s yaml 可选：customTags 处理 !Ref 之类
        customTags = [
          "!Ref scalar"
          "!GetAtt scalar"
          "!Sub scalar"
        ];
      };
    };

    # JSON
    jsonls = {
      enable = true;
      settings.json = {
        schemas.__raw = "require('schemastore').json.schemas()";
        validate.enable = true;
        format.enable = false; # 格式化交给 conform
      };
    };
  };

  # SchemaStore 插件：提供最新 schema 库
  extraPlugins = [ pkgs.vimPlugins.SchemaStore-nvim ];

  # 格式化
  plugins.conform-nvim.settings = {
    formatters_by_ft = {
      yaml = [ "prettier" ];
      json = [ "prettier" ];
      jsonc = [ "prettier" ];
    };
  };

  # lint（可选）：jsonlint/yamllint
  # plugins.lint = {
  #   lintersByFt = {
  #     yaml = [ "yamllint" ];
  #     json = [ "jsonlint" ];
  #   };
  # };

  extraPackages = [
    pkgs.prettier
    # pkgs.yamllint
    # pkgs.jsonlint
  ];
}
