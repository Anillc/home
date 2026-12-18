{ config, pkgs, ... }: {
  sops.secrets.omp-llm-key.sopsFile = ./secrets.yaml;

  home.packages = [ pkgs.omp ];
  home.file.".omp/agent/models.yml".text = ''
    providers:
      llm:
        baseUrl: https://llm.ani.llc/v1
        apiKey: "!cat ${config.sops.secrets.omp-llm-key.path}"
        api: openai-responses
        compat:
          sessionHeader: x-opencode-session
        discovery:
          type: openai-models-list
  '';
}
