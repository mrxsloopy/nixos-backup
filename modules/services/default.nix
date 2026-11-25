{ ... }:

{
  imports = [
    ./tailscale.nix
    ./ups.nix
    ./vaultwarden.nix
    ./caddy.nix
    ./forgejo.nix
    ./adguardhome.nix
    ./podman.nix
    ./open-webui.nix
    ./avahi.nix
    ./searxng.nix
  ];
}
