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
      zinit
      kubectl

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
    };

    programs.direnv.enable = true;
  };
}
