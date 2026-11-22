{ ... }:

{
  virtualisation.podman = {
    enable = true;
    defaultNetworkSettings.dns_enabled = true;
  };
}
