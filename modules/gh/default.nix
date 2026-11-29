{ config, ... }: {
  programs.gh = {
    enable = true;
    settings.git_protocol = "ssh";
  };

  sops.secrets.gh-token.sopsFile = ./secrets.yaml;

  sops.templates."gh-hosts.yml" = {
    path = "${config.xdg.configHome}/gh/hosts.yml";
    mode = "0400";
    content = ''
      github.com:
          user: Anillc
          oauth_token: ${config.sops.placeholder.gh-token}
          git_protocol: ssh
    '';
  };
}
