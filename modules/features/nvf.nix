{inputs, ...}: {
  flake.nixosModules.nvf = {
    imports = [inputs.nvf.nixosModules.default];

    programs.nvf = {
      enable = true;
      settings.vim = {
        viAlias = true;
        vimAlias = true;

        theme = {
          enable = true;
          default = "catppuccin";
          themes.catppuccin = {
            enable = true;
            setupOpts = {
              flavour = "mocha";
              transparent_background = true;
            };
          };
        };

        options = {
          tabstop = 2;
          softtabstop = 2;
          shiftwidth = 2;
          expandtab = true;
        };

        statusline.lualine.enable = true;
        filetree.neo-tree.enable = true;
        telescope.enable = true;
        autocomplete.blink-cmp.enable = true;
        git.gitsigns.enable = true;
        ui.noice.enable = true;
        binds.whichKey.enable = true;

        lsp = {
          enable = true;
          formatOnSave = true;
          trouble.enable = true;
          lightbulb.enable = true;

          # Tailwind CSS LSP (moved from languages.tailwind in recent nvf)
          presets.tailwindcss-language-server.enable = true;
        };

        debugger.nvim-dap = {
          enable = true;
          ui.enable = true;
        };

        languages = {
          enableFormat = true;
          enableTreesitter = true;
          enableExtraDiagnostics = true;

          # Nix & Config
          nix.enable = true;
          markdown.enable = true;
          bash.enable = true;
          toml.enable = true;
          json.enable = true;
          yaml.enable = true;

          # Systems & Low-Level
          assembly.enable = true; # asm-lsp + Treesitter
          zig.enable = true; # zls + Treesitter + LLDB DAP
          odin.enable = true; # ols + Treesitter
          clang.enable = true; # C / C++
          python.enable = true;
          lua.enable = true;

          # Web Development
          html.enable = true;
          css.enable = true;
          scss.enable = true;
          typescript.enable = true; # JS / TS (ts_ls + prettier/eslint)
          tsx.enable = true; # JSX / TSX
        };
      };
    };
  };
}
