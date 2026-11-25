{ config, ... }:

{
  age.secrets."searxng-secret".file = ../../secrets/searxng-secret.age;

  virtualisation.oci-containers.containers.searxng = {
    image = "docker.io/searxng/searxng:latest";
    ports = [ "127.0.0.1:8888:8080" ];
    volumes = [ "/var/lib/searxng:/etc/searxng" ];
    environment = {
      SEARXNG_BASE_URL = "http://localhost:8888/";
    };
    environmentFiles = [ config.age.secrets."searxng-secret".path ];
  };
}
