let
  modules = [
    ../modules/core.nix
    ../modules/nix.nix
    ../modules/nix-netrc
    ../modules/gpg.nix
    ../modules/git.nix
    ../modules/gh
    ../modules/shell.nix
    ../modules/nvim
    ../modules/atuin
    ../modules/gpg-agent.nix
    ../modules/ssh.nix
    ../modules/omp
    ../modules/dsh.nix
    ../modules/ghostty.nix
    ../modules/desktop
    ../modules/crossgram.nix
    ../modules/vivaldi.nix
    ../modules/fcitx5.nix
    ../modules/multica
    ../modules/dokploy
    ../modules/singbox
    ../modules/kagi.nix
  ];
in {
  imports = modules;
  secrets.modules = modules;
  secrets.keys.age = [
    "age1p9vcj2y2q59reuswpwjdqj8j3gz5yhz77qm9qeua4f5cc3xe8gqqf698t8" # duet
  ];

  singbox.node = "duet";
}
