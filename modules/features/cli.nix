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

      # Modern CLI replacements
      ripgrep
      fd
      eza
      bat
      fzf
      zoxide
      jq
      yq-go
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
    };

    programs.direnv.enable = true;
  };
}
