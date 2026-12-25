{ dirContents, ... }:
{
  imports = dirContents ./. [ ];

  # snacks 是一组简单功能的集合
  config.plugins.snacks = {
    enable = true;
    settings = {
      bigfile.enabled = true; # 大文件自动禁用高亮等重功能
      indent.enabled = true; # 缩进参考线
      notifier.enabled = true; # 右上角通知
      quickfile.enabled = true; # 加速文件打开
      statuscolumn.enabled = true; # 替代 LazyVim 的 statuscolumn
      words.enabled = true; # 光标下单词引用高亮
      scroll.enabled = true; # 平滑滚动

      # 接管 vim.ui.input, 变成好看的悬浮窗
      input = {
        enabled = true;
        icon = " "; # 输入框左侧图标
        win = {
          style = "input";
          border = "rounded"; # 直角 → 圆角
          title_pos = "center";
          relative = "cursor";
          row = -3;
          col = 0;
          width = 40; # 固定宽度，默认可能太窄
        };
      };
    };
  };
}
