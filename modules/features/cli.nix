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

      # Load Powerlevel10k prompt theme directly from Nix store
      promptInit = ''
        source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
      '';

      # Load plugins first, then bake your .zshrc directly into /etc/zshrc
      interactiveShellInit =
        ''
          ZVM_INSERT_MODE_CURSOR=$ZVM_CURSOR_BLINKING_BEAM
          ZVM_NORMAL_MODE_CURSOR=$ZVM_CURSOR_BLOCK

          source ${pkgs.zsh-vi-mode}/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh
          source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
        ''
        + builtins.readFile ./.zshrc;
    };

    programs.direnv.enable = true;
  };
}
