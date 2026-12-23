{
  plugins.snacks = {
    enable = true;
    settings = {
      bigfile.enabled = true; # 大文件自动禁用高亮等重功能
      dashboard.enabled = true; # 启动页
      indent.enabled = true; # 缩进参考线
      notifier.enabled = true; # 右上角通知
      quickfile.enabled = true; # 加速文件打开
      statuscolumn.enabled = true; # 替代 LazyVim 的 statuscolumn
      words.enabled = true; # 光标下单词引用高亮
    };
  };
}
