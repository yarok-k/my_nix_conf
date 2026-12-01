{ pkgs, pkgs-unstable, inputs, ... }:
{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting # отключает приветствие
    '';
    shellAliases = {
      dev = "nix develop ~/Dotfiles/nixos";
      dev_py = "nix develop ~/Dotfiles/nixos#dev_py";
      dev_c = "nix develop ~/Dotfiles/nixos#dev_c";
      hshell = "nix develop ~/Dotfiles/nixos#h_dev";
      devops = "nix develop ~/Dotfiles/nixos#devops";
    };
  };
}
