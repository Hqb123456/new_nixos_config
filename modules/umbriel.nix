{ umbriel, ... }:

{
  imports = [
    umbriel.nixosModules.default
  ];

  programs.umbriel.enable = true;
}
