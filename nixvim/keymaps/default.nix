{ dirContents, ... }: {
  imports = dirContents ./. [ ];

  config.keymaps = [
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
    {
      mode = [
        "n"
        "i"
      ];
      key = "<Esc>";
      action = "<cmd>noh<cr><Esc>";
      options.desc = "Escape and Clear hlsearch";
    }
  ];
}
