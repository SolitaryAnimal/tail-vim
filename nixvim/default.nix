{ nixvim, system, ... }:
nixvim.lib.evalNixvim {
  inherit system;

  modules = [
    ./config/options.nix
    ./config/keymaps.nix
    ./plugins/ui.nix
    ./plugins/editor.nix
    ./plugins/snacks.nix
    ./plugins/treesitter.nix
    ./plugins/completion.nix
    ./plugins/picker.nix
  ];
}
