{
  keymaps = [
    {
      mode = "n";
      key = "<leader>qq";
      action = "<cmd>qa<cr>";
      options.desc = "Quit All";
    }
    {
      mode = "n";
      key = "<S-h>";
      action = "<cmd>bprevious<cr>";
      options.desc = "Prev Buffer";
    }
    {
      mode = "n";
      key = "<S-l>";
      action = "<cmd>bnext<cr>";
      options.desc = "Next Buffer";
    }
  ]
  ++
    # Buffer 的操作快捷键
    [
      # buffer 切换（LazyVim 用 <S-h>/<S-l> 和 [b/]b）
      {
        mode = "n";
        key = "<S-h>";
        action = "<cmd>bprevious<cr>";
        options.desc = "Prev Buffer";
      }
      {
        mode = "n";
        key = "<S-l>";
        action = "<cmd>bnext<cr>";
        options.desc = "Next Buffer";
      }
      {
        mode = "n";
        key = "[b";
        action = "<cmd>bprevious<cr>";
        options.desc = "Prev Buffer";
      }
      {
        mode = "n";
        key = "]b";
        action = "<cmd>bnext<cr>";
        options.desc = "Next Buffer";
      }
      {
        mode = "n";
        key = "<leader>bb";
        action = "<cmd>e #<cr>";
        options.desc = "Switch to Other Buffer";
      }
      {
        mode = "n";
        key = "<leader>`";
        action = "<cmd>e #<cr>";
        options.desc = "Switch to Other Buffer";
      }

      # 删除 buffer（用 snacks.bufdelete 保留窗口布局）
      {
        mode = "n";
        key = "<leader>bd";
        action.__raw = "function() Snacks.bufdelete() end";
        options.desc = "Delete Buffer";
      }
      {
        mode = "n";
        key = "<leader>bo";
        action.__raw = "function() Snacks.bufdelete.other() end";
        options.desc = "Delete Other Buffers";
      }
      {
        mode = "n";
        key = "<leader>bD";
        action = "<cmd>bd<cr>";
        options.desc = "Delete Buffer and Window";
      }

      # 左右侧删除（LazyVim 有，依赖 bufferline）
      {
        mode = "n";
        key = "<leader>bl";
        action = "<cmd>BufferLineCloseLeft<cr>";
        options.desc = "Delete Buffers to the Left";
      }
      {
        mode = "n";
        key = "<leader>br";
        action = "<cmd>BufferLineCloseRight<cr>";
        options.desc = "Delete Buffers to the Right";
      }
      {
        mode = "n";
        key = "<leader>bp";
        action = "<cmd>BufferLineTogglePin<cr>";
        options.desc = "Toggle Pin";
      }
      {
        mode = "n";
        key = "<leader>bP";
        action = "<cmd>BufferLineGroupClose ungrouped<cr>";
        options.desc = "Delete Non-Pinned Buffers";
      }
    ]
  ++
    # 窗口操作快捷键
    [
      # 窗口间移动（LazyVim 核心简化：省去 <C-w> 前缀）
      {
        mode = "n";
        key = "<C-h>";
        action = "<C-w>h";
        options.desc = "Go to Left Window";
      }
      {
        mode = "n";
        key = "<C-j>";
        action = "<C-w>j";
        options.desc = "Go to Lower Window";
      }
      {
        mode = "n";
        key = "<C-k>";
        action = "<C-w>k";
        options.desc = "Go to Upper Window";
      }
      {
        mode = "n";
        key = "<C-l>";
        action = "<C-w>l";
        options.desc = "Go to Right Window";
      }

      # 调整窗口大小
      {
        mode = "n";
        key = "<C-Up>";
        action = "<cmd>resize +2<cr>";
        options.desc = "Increase Window Height";
      }
      {
        mode = "n";
        key = "<C-Down>";
        action = "<cmd>resize -2<cr>";
        options.desc = "Decrease Window Height";
      }
      {
        mode = "n";
        key = "<C-Left>";
        action = "<cmd>vertical resize -2<cr>";
        options.desc = "Decrease Window Width";
      }
      {
        mode = "n";
        key = "<C-Right>";
        action = "<cmd>vertical resize +2<cr>";
        options.desc = "Increase Window Width";
      }

      # <leader>w 组：分屏与窗口操作
      {
        mode = "n";
        key = "<leader>w-";
        action = "<C-w>s";
        options.desc = "Split Window Below";
      }
      {
        mode = "n";
        key = "<leader>w|";
        action = "<C-w>v";
        options.desc = "Split Window Right";
      }
      {
        mode = "n";
        key = "<leader>-";
        action = "<C-w>s";
        options.desc = "Split Window Below";
      }
      {
        mode = "n";
        key = "<leader>|";
        action = "<C-w>v";
        options.desc = "Split Window Right";
      }
      {
        mode = "n";
        key = "<leader>wd";
        action = "<C-w>c";
        options.desc = "Delete Window";
      }
      {
        mode = "n";
        key = "<leader>wm";
        action.__raw = "function() Snacks.zoom() end";
        options.desc = "Toggle Zoom";
      }
    ];
}
