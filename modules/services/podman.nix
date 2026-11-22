{ ... }:

{
  virtualisation.podman = {
    enable = true;
    defaultNetwork.dns_enabled = true;
  };
}
