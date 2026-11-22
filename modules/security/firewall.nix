{ ... }:

{
  networking.firewall.allowedTCPPorts = [ 22 443 53 3001 8080 ];
  networking.firewall.trustedInterfaces = [ "tailscale0" ];
  networking.firewall.allowedUDPPorts = [ 53 5353 ];
  # checkReversePath = "loose";
}
