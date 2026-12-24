{ config, pkgs, inputs', ... }: {
  programs.bash = {
    enable = true;
    bashrcExtra = ''
      if ${pkgs.gnugrep}/bin/grep -qv 'fish' /proc/$PPID/comm && [[ $SHLVL == [1,2] ]] && [[ -z "$BASH_EXECUTION_STRING" ]]; then
        shopt -q login_shell && LOGIN_OPTION="--login" || LOGIN_OPTION=""
        SHELL=${config.programs.fish.package}/bin/fish exec ${config.programs.fish.package}/bin/fish $LOGIN_OPTION
      fi
    '';
  };
  home.packages = with pkgs; with fishPlugins; [
    dtach plugin-git puffer done zoxide
    inputs'.sakanajs.packages.default
  ];
  # fix dtach `ctrl-\` and ssh `enter ~.`
  home.sessionVariables.fish_features = "no-query-term";
  programs.fish = {
    enable = true;
    shellAliases = {
      pb = "curl --data-binary @- https://pb.nichi.co/";
      s = "systemctl";
      suser = "systemctl --user";
    };
    functions.a = ''
      set -l name main
      set -q argv[1]; and set name $argv[1]
      set -l cmd fish
      test (count $argv) -gt 1; and set cmd $argv[2..-1]
      dtach -A /tmp/dtach-$name.sock -e '^a' $cmd
    '';
    interactiveShellInit = ''
      set fish_greeting
      __git.init
      zoxide init fish --cmd z | source
      fish_vi_key_bindings
      bind -M insert -m default jj backward-char force-repaint
      for mode in (bind --list-modes)
        bind -M $mode ctrl-c cancel-commandline
        bind -M $mode ctrl-right forward-word
        bind -M $mode ctrl-left backward-word
        bind -M $mode shift-right forward-token
        bind -M $mode shift-left backward-token
      end
    '';
  };
  programs.starship = {
    enable = true;
    settings = {
      format = "$all$time$line_break$battery$status$character";
      directory.truncation_length = 8;
      nix_shell.format = "via [$symbol]($style)";
      time = {
        disabled = false;
        format = "at [$time]($style)";
      };
      scala.disabled = true;
    };
  };
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
