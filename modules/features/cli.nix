{...}: {
  flake.nixosModules.cli = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # Core & editing
      git
      neovim
      wget
      curl
      unzip
      zip
      jujutsu
      lazygit

      # Modern CLI replacements
      ripgrep
      fd
      eza
      bat
      fzf
      zoxide
      jq
      yq-go
      yazi
      gh
      rustup
      kubectl
      zsh-completions
      sesh

      # System & hardware inspection
      btop
      fastfetch
      pciutils
      usbutils
      killall
      tree
    ];

    programs.git.enable = true;
    programs.nix-ld.enable = true;

    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;

      promptInit = ''
        source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
      '';

      interactiveShellInit =
        ''
          ZVM_INSERT_MODE_CURSOR=$ZVM_CURSOR_BLINKING_BEAM
          ZVM_NORMAL_MODE_CURSOR=$ZVM_CURSOR_BLOCK

          source ${pkgs.zsh-vi-mode}/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh
          source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
        ''
        + builtins.readFile ./.zshrc;
    };

    programs.tmux = {
      enable = true;
      baseIndex = 1;
      escapeTime = 0;
      historyLimit = 1000000;
      keyMode = "vi";
      terminal = "tmux-256color";

      plugins = with pkgs.tmuxPlugins; [
        sensible
        yank
        resurrect
        continuum
        tmux-thumbs
        tmux-fzf
        fzf-tmux-url
        catppuccin
        tmux-sessionx
        tmux-floax
        vim-tmux-navigator
      ];

      # Set prefix, bindings, and @plugin options BEFORE plugins load
      extraConfigBeforePlugins = ''
        set -g mouse on
        set -g focus-events on
        set -ag terminal-overrides ",xterm-256color:RGB,xterm-kitty:RGB,xterm-ghostty:RGB,*:Tc"

        # Prefix: Alt+F
        unbind C-b
        set -g prefix M-f
        bind M-f send-prefix

        # General & session options
        set -g visual-activity off
        set -gq allow-passthrough on
        set -g detach-on-destroy off
        set -g renumber-windows on
        set -g set-clipboard on
        set -g status-position top

        # Colors & popups
        set -g message-style "fg=#ffffff,bg=#cc6666"
        set -g mode-style "fg=#ffffff,bg=#b294bb"
        set -g copy-mode-match-style "fg=#ffffff,bg=#81a2be"
        set -g copy-mode-current-match-style "fg=#ffffff,bg=#b294bb"
        set -g pane-active-border-style 'bg=default'
        set -g pane-border-style 'fg=brightblack,bg=default'
        set -g popup-style "bg=default"
        set -g popup-border-style "fg=#607d8b,bg=default"
        set -g popup-border-lines rounded

        # Keybindings
        bind ^X lock-server
        bind ^C new-window -c "$HOME"
        bind ^D detach
        bind * list-clients
        bind H previous-window
        bind L next-window
        bind r command-prompt "rename-window %%"
        bind R source-file /etc/tmux.conf
        bind ^A last-window
        bind ^W list-windows
        bind w list-windows
        bind z resize-pane -Z
        bind ^L refresh-client
        bind l refresh-client
        bind | split-window
        bind s split-window -v -c "#{pane_current_path}"
        bind v split-window -h -c "#{pane_current_path}"
        bind '"' choose-window
        bind -n C-h select-pane -L
        bind -n C-j select-pane -D
        bind -n C-k select-pane -U
        bind -n C-l select-pane -R
        bind -r -T prefix , resize-pane -L 20
        bind -r -T prefix . resize-pane -R 20
        bind -r -T prefix - resize-pane -D 7
        bind -r -T prefix = resize-pane -U 7
        bind : command-prompt
        bind * setw synchronize-panes
        bind P set pane-border-status
        bind c kill-pane
        bind x swap-pane -D
        bind S choose-session
        bind N new-session
        bind K send-keys "clear"\; send-keys "Enter"
        bind-key -T copy-mode-vi v send-keys -X begin-selection

        # Plugin options
        set -g @fzf-url-fzf-options '-p 60%,30% --prompt="   " --border-label=" Open URL "'
        set -g @fzf-url-history-limit '2000'

        set -g @floax-width '80%'
        set -g @floax-height '80%'
        set -g @floax-border-color 'magenta'
        set -g @floax-text-color 'blue'
        set -g @floax-bind 'p'
        set -g @floax-change-path 'true'

        set -g @sessionx-bind-zo-new-window 'ctrl-y'
        set -g @sessionx-auto-accept 'off'
        set -g @sessionx-bind 'o'
        set -g @sessionx-window-height '80%'
        set -g @sessionx-window-width '80%'
        set -g @sessionx-zoxide-mode 'on'
        set -g @sessionx-custom-paths-subdirectories 'false'
        set -g @sessionx-filter-current 'false'
        set -g @sessionx-fzf-builtin-tmux 'on'
        set -g @sessionx-additional-options "--color bg:-1,preview-bg:-1,gutter:-1,bg+:#37474f,fg:#eceff1,fg+:#ffffff,hl:#00e5ff,hl+:#00e5ff,info:#80cbc4,prompt:#00e5ff,pointer:#00e5ff,marker:#64ffda,spinner:#00e5ff,header:#80cbc4,border:#607d8b,preview-border:#607d8b"

        set -g @continuum-restore 'on'

        set -g @catppuccin_window_left_separator ""
        set -g @catppuccin_window_left_separator_inverse "yes"
        set -g @catppuccin_window_right_separator " "
        set -g @catppuccin_window_middle_separator " "
        set -g @catppuccin_window_number_position "right"
        set -g @catppuccin_window_default_fill "all"
        set -g @catppuccin_window_current_fill "all"
        set -g @catppuccin_window_current_text "#{pane_current_path}"
        set -g @catppuccin_status_modules_right "application session"
        set -g @catppuccin_status_left_separator ""
        set -g @catppuccin_status_right_separator " "
        set -g @catppuccin_status_right_separator_inverse "yes"
        set -g @catppuccin_status_fill "all"
        set -g @catppuccin_status_connect_separator "no"
        set -g @catppuccin_meetings_text "#($HOME/.config/tmux/scripts/cal.sh)"
        set -g @catppuccin_status_background "default"
      '';

      # Custom transparent statusline pills run AFTER Catppuccin loads
      extraConfig = ''
        set -g status-left ""
        set -g status-bg default
        set -g status-style bg=default
        set -g window-status-separator ""
        setw -g window-status-style "bg=default,fg=default"
        setw -g window-status-current-style "bg=default,fg=default"

        setw -g window-status-current-format "#[fg=#fab387,bg=default]█#[fg=#1e1e2e,bg=#fab387,bold] #{b:pane_current_path} #I #[fg=#fab387,bg=default]█ "
        setw -g window-status-format "#[fg=#24283b,bg=default]#[fg=#7aa2f7,bg=#24283b]  #[fg=#c0caf5,bg=#24283b]#W #I #[fg=#24283b,bg=default] "
        set -g status-right "#[fg=#f5c2e7,bg=default]#[fg=#1e1e2e,bg=#f5c2e7]  #[fg=#cdd6f4,bg=#313244] #{pane_current_command} #[fg=#313244,bg=default] #[fg=#{?client_prefix,#f38ba8,#a6e3a1},bg=default]#[fg=#1e1e2e,bg=#{?client_prefix,#f38ba8,#a6e3a1}]  #[fg=#cdd6f4,bg=#313244] #S #[fg=#313244,bg=default]"
      '';
    };

    programs.direnv.enable = true;
  };
}
