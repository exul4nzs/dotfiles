{inputs, ...}: {
  flake.nixosModules.nvf = {pkgs, ...}: {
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
              float = {
                transparent = true;
                solid = false;
              };
            };
          };
        };

        options = {
          tabstop = 2;
          softtabstop = 2;
          shiftwidth = 2;
          expandtab = true;
        };

        autopairs.nvim-autopairs = {
          enable = true;
          setupOpts = {
            check_ts = true; # uses Treesitter so it won't double-pair inside strings/comments
          };
        };

        statusline.lualine.enable = true;
        filetree.neo-tree.enable = true;
        telescope.enable = true;
        autocomplete.blink-cmp = {
          enable = true;
          setupOpts = {
            keymap = {
              preset = "super-tab";
            };
            cmdline = {
              keymap = {
                preset = "inherit";
              };
              completion.menu.auto_show = true;
            };
          };
        };

        git.gitsigns.enable = true;
        ui.noice = {
          enable = true;
          setupOpts = {
            presets.bottom_search = false;
            cmdline.format = {
              search_down.view = "cmdline_popup";
              search_up.view = "cmdline_popup";
            };
          };
        };

        binds.whichKey = {
          enable = true;
          setupOpts = {
            preset = "helix";
            win = {
              border = "rounded";
              wo.winblend = 0;
            };
          };
        };

        utility = {
          surround.enable = true;
          motion.flash-nvim = {
            enable = true;
            setupOpts.modes.char.jump_labels = true;
          };
        };

        # Dashboard with Recent Files & Projects (replaces Lazy/Mason home screen)
        utility.snacks-nvim = {
          enable = true;
          setupOpts = {
            dashboard = {
              enabled = true;
              preset = {
                keys = [
                  {
                    icon = " ";
                    key = "f";
                    desc = "Find File";
                    action = ":lua Snacks.dashboard.pick('files')";
                  }
                  {
                    icon = " ";
                    key = "n";
                    desc = "New File";
                    action = ":ene | startinsert";
                  }
                  {
                    icon = " ";
                    key = "g";
                    desc = "Find Text";
                    action = ":lua Snacks.dashboard.pick('live_grep')";
                  }
                  {
                    icon = " ";
                    key = "r";
                    desc = "Recent Files";
                    action = ":lua Snacks.dashboard.pick('oldfiles')";
                  }
                  {
                    icon = " ";
                    key = "c";
                    desc = "NixOS Config";
                    action = ":lua Snacks.dashboard.pick('files', {cwd = '/etc/nixos'})";
                  }
                  {
                    icon = " ";
                    key = "q";
                    desc = "Quit";
                    action = ":qa";
                  }
                ];
              };
              sections = [
                {section = "header";}
                {
                  section = "keys";
                  gap = 1;
                  padding = 1;
                }
                {
                  icon = " ";
                  title = "Recent Files";
                  section = "recent_files";
                  indent = 2;
                  padding = 1;
                }
                {
                  icon = " ";
                  title = "Projects";
                  section = "projects";
                  indent = 2;
                  padding = 1;
                }
              ];
            };
          };
        };

        extraPlugins = {
          vim-tmux-navigator = {
            package = pkgs.vimPlugins.vim-tmux-navigator;
          };
        };

        luaConfigRC.tmuxNavigator = ''
          vim.g.tmux_navigator_no_mappings = 1
          vim.keymap.set({ "n", "t" }, "<C-h>", "<cmd>TmuxNavigateLeft<cr>", { silent = true })
          vim.keymap.set({ "n", "t" }, "<C-j>", "<cmd>TmuxNavigateDown<cr>", { silent = true })
          vim.keymap.set({ "n", "t" }, "<C-k>", "<cmd>TmuxNavigateUp<cr>", { silent = true })
          vim.keymap.set({ "n", "t" }, "<C-l>", "<cmd>TmuxNavigateRight<cr>", { silent = true })
        '';

        # Ensure floating popups & which-key stay completely transparent
        luaConfigRC.transparentFloats = ''
          vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
          vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" })
          vim.api.nvim_set_hl(0, "WhichKeyNormal", { bg = "none" })
          vim.api.nvim_set_hl(0, "WhichKeyBorder", { bg = "none" })
        '';

        lsp = {
          enable = true;
          formatOnSave = true;
          trouble.enable = true;
          lightbulb.enable = true;

          # Tailwind CSS LSP (moved from languages.tailwind in recent nvf) [2.2.1]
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

          # Nix, Shell & Config
          nix.enable = true;
          markdown.enable = true;
          bash.enable = true;
          zsh.enable = true;
          toml.enable = true;
          json.enable = true;
          yaml.enable = true;
          xml.enable = true;
          docker.enable = true;
          env.enable = true;
          make.enable = true;
          cmake.enable = true;
          just.enable = true;
          jq.enable = true;
          http.enable = true;
          # fish.enable = true;
          # nu.enable = true;
          # powershell.enable = true;
          # awk.enable = true;
          # hcl.enable = true; # Terraform / OpenTofu
          # protobuf.enable = true;
          # gettext.enable = true;
          # fluent.enable = true;

          # Systems, Embedded & Low-Level
          assembly.enable = true; # asm-lsp + Treesitter
          zig.enable = true; # zls + Treesitter + LLDB DAP
          odin.enable = true; # ols + Treesitter
          clang.enable = true; # C / C++
          rust.enable = true;
          go.enable = true;
          arduino.enable = true; # Useful for your electronics/microcontroller work
          python.enable = true;
          lua.enable = true;
          sql.enable = true;
          # csharp.enable = true;
          # fsharp.enable = true;
          # java.enable = true;
          # kotlin.enable = true;
          # scala.enable = true;
          # dart.enable = true;
          # elixir.enable = true;
          # gleam.enable = true;
          # haskell.enable = true;
          # ocaml.enable = true;
          # standard-ml.enable = true;
          # lisp.enable = true;
          # nim.enable = true;
          # ruby.enable = true;
          # vala.enable = true;
          # julia.enable = true;
          # r.enable = true;

          # Web Development
          html.enable = true;
          css.enable = true;
          scss.enable = true;
          typescript.enable = true; # JS / TS (ts_ls + prettier/eslint)
          tsx.enable = true; # JSX / TSX
          # astro.enable = true;
          # svelte.enable = true;
          # vue.enable = true;
          # graphql.enable = true;
          # php.enable = true;
          # jinja.enable = true;
          # liquid.enable = true;
          # pug.enable = true;
          # tera.enable = true;
          # twig.enable = true;

          # Documents, Graphics & CAD
          tex.enable = true; # LaTeX
          typst.enable = true;
          # glsl.enable = true;
          # gdscript.enable = true;
          # qml.enable = true;
          # openscad.enable = true;
          # beancount.enable = true;
        };
      };
    };
  };
}
