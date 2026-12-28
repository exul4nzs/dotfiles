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
      zsh-vi-mode
      zsh-syntax-highlighting
      zsh-completions
      zsh-autosuggestions
      zsh-fzf-tab
      zsh-powerlevel10k

      # System & hardware inspection
      btop
      fastfetch
      pciutils
      usbutils
      killall
      tree
    ];
    environment.pathsToLink = ["/share/zsh"];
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

      # Load zsh-vi-mode and fzf-tab directly from Nix store
      interactiveShellInit = ''
        source ${pkgs.zsh-vi-mode}/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh
        source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
      '';
    };

    programs.direnv.enable = true;
  };
}
