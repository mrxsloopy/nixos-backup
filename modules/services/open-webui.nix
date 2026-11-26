{ config, ... }:

{
  age.secrets."openrouter-api".file = ../../secrets/openrouter-api.age;

  virtualisation.oci-containers.containers.open-webui = {
    image = "ghcr.io/open-webui/open-webui:v0.13.5"; # :main
    ports = [ "0.0.0.0:8080:8080" ];
    volumes = [ "/var/lib/open-webui:/app/backend/data" ];
    environment = {
      OPENAI_API_BASE_URL = "https://openrouter.ai/api/v1";
      WEBUI_AUTH = "true";
      RAG_EMBEDDING_ENGINE = "";
    };
    environmentFiles = [ config.age.secrets."openrouter-api".path ];

    extraOptions = [
      "--dns=192.168.98.245" # local dns server
    ];
  };
}
