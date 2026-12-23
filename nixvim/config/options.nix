{
  globals = {
    mapleader = " ";
    maplocalleader = "\\";
  };

  opts = {
    # 行号
    number = true;
    relativenumber = true;

    # 缩进（LazyVim 默认 2 空格）
    expandtab = true;
    shiftwidth = 2;
    tabstop = 2;
    shiftround = true;
    smartindent = true;

    # 搜索
    ignorecase = true; # 全小写时忽略大小写
    smartcase = true; # 含大写时精确匹配

    # 系统剪贴板
    clipboard = "unnamedplus";

    # 持久撤销
    undofile = true;
    undolevels = 10000;

    # 分屏方向
    splitbelow = true;
    splitright = true;

    # 外观
    termguicolors = true;
    cursorline = true; # 高亮光标行
    signcolumn = "yes";
    wrap = false;
    scrolloff = 4;
    sidescrolloff = 8;

    timeoutlen = 300; # 建议补上，which-key 弹出更快
    updatetime = 200;
  };
}
