{
  plugins.neo-tree = {
    enable = true;
    settings = {
      sources = [
        "filesystem"
        "buffers"
        "git_status"
      ];
      filesystem = {
        bind_to_cwd = false;
        follow_current_file.enabled = true; # 树自动定位到当前文件
        use_libuv_file_watcher = true; # 文件变化自动刷新
      };
      window.mappings = {
        l = "open";
        h = "close_node";
        "<space>" = "none"; # 空格留给 leader
        P = {
          command = "toggle_preview";
          config.use_float = false;
        };
      };
    };
  };

  keymaps = [
    {
      mode = "n";
      key = "<leader>e";
      action = "<cmd>Neotree toggle<cr>";
      options.desc = "Explorer NeoTree";
    }
    {
      mode = "n";
      key = "<leader>ge";
      action = "<cmd>Neotree git_status toggle<cr>";
      options.desc = "Git Explorer";
    }
    {
      mode = "n";
      key = "<leader>be";
      action = "<cmd>Neotree buffers toggle<cr>";
      options.desc = "Buffer Explorer";
    }
  ];
}
