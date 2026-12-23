let
  modules = [
    ../modules/core.nix
    ../modules/nix.nix
    ../modules/gpg.nix
    ../modules/git.nix
    ../modules/shell.nix
    ../modules/nvim
    ../modules/atuin
  ];
in {
  imports = modules;
  secrets.modules = modules;
  secrets.keys.age = [
    "age14qre8mr77uwwpzsk8na65ex92ulfewus37prer4yl62pjsdq7f6srrxpmu" # cola
    "age1z0tt5kr6maz5wv35pc73w7h5wrt0hpl06c7alskj6yuvttfrz9vqt75fzv" # hk
    "age1t6wjdm624k6fqcdy8m5ayj3ff6s8dpylqq24q78alwrvrrjq0vesxp8906" # home
    "age1380glkudxufzscly9e5ne68uns9dge39vns4ckanjhrxdfd979kq8wkcdn" # trunc
    "age1r5q7egekf6gdhuskty3p54j5hwpr6elvzdj08d7278mf7j9fdf6sq9n0kq" # turn
    "age1akz375lf9glvmr0rur4xyh80xjq7utg5apvwy5l33x5x9pcgkp5sr40e05" # pi
  ];
  home.username = "root";
  home.homeDirectory = "/root";
}
