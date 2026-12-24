{ pkgs, ... }:
{
  plugins.lint = {
    enable = true;
    lintersByFt = {
      sh = [ "shellcheck" ];
    };
    # 触发事件默认就是 BufWritePost/BufReadPost/InsertLeave，与 LazyVim 一致
  };

  extraPackages = [
    pkgs.shellcheck
  ];
}
