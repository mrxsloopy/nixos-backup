{ ... }:

{
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    #defaultNetwork.dns_enabled = true;
  };
}
