# configuration.nix (with `inputs` passed through `specialArgs`)
{ pkgs, inputs, ... }:
let
  bennu = inputs.bennu.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  environment.systemPackages = [ bennu ];
  systemd.packages = [ bennu ];       # bennu-search.service, bennu-portal.service
  services.dbus.packages = [ bennu ];
  # Optional, to offer Bennu as the file chooser (then select it in portals.conf):
  xdg.portal.extraPortals = [ bennu ];
}
