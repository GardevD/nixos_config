{ config, lib, pkgs, ... }:
{
  home.packages = [
    # requirements https://github.com/nvim-treesitter/nvim-treesitter/tree/main?tab=readme-ov-file#requirements
    pkgs.tree-sitter
    pkgs.gcc
  ];

  programs.neovim = {
    enable = true;
    withPython3 = true;
    vimAlias = true;
    extraPackages = with pkgs; [
      lua-language-server
      stylua
      ripgrep
    ];

    plugins = with pkgs.vimPlugins; [
      bufferline-nvim # line of tabs for buffers
      cmp-buffer # completion suggestions from current buffer
      cmp-nvim-lsp # completion suggestions from lsp
      cmp-path # filesystem completion
      conform-nvim # for formatters TODO: look at this later
      # dressing-nvim
      flash-nvim
      gitsigns-nvim
      indent-blankline-nvim # indentation lines
      # lualine-nvim cooler status line, maybe later
      neo-tree-nvim # file tree sidebar
      nui-nvim # ui library for popups
      nvim-cmp # completion engine
      nvim-lint # same as below but for linters
      nvim-lspconfig # configuration helpers for LSP clients
      # nvim-spectre replace things in all files could be good
      nvim-treesitter
      nvim-treesitter-context # Keeps the current code context visible at the top of the window. TODO: check if acctually useful
      nvim-web-devicons # nerdfont icons for example for neo-tree
      persistence-nvim 
      plenary-nvim # bunch of lua nvim helper functions (like async stuff) used by other plugins like telescope
      telescope-fzf-native-nvim # faster fuzzy matching algorithm
      telescope-nvim
      todo-comments-nvim
      # trouble-nvim
      vim-illuminate # highlight other occurances of the keyword under cursor
      vim-startuptime
      catppuccin-nvim 
      gruvbox # TODO: will keep it for now but in the future maybe delete?
      tokyonight-nvim # TODO: will keep it for now but in the future maybe delete?
    ];

    initLua = ''
      require("options")
      require("keymaps")

      -- load files from plugins
      for _, file in ipairs(vim.fn.readdir(vim.fn.stdpath("config") .. "/lua/plugins")) do
        if file:match("%.lua$") and file ~= "init.lua" then
          require("plugins." .. file:gsub("%.lua$", ""))
        end
      end
    '';
  };

  # https://github.com/nvim-treesitter/nvim-treesitter#i-get-query-error-invalid-node-type-at-position
  xdg.configFile."nvim/parser".source =
    let
    parsers = pkgs.symlinkJoin {
      name = "treesitter-parsers";
      paths = (pkgs.vimPlugins.nvim-treesitter.withPlugins (plugins: with plugins; [
            c
            lua
            nix
            python
            rust
            typst
      ])).dependencies;
    };
  in
    "${parsers}/parser";

  xdg.configFile."nvim/lua".source = ./lua;
}
