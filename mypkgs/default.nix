{
  pkgs,
  inputs,
  ...
}:
{
  dsh = pkgs.callPackage ./dsh/package.nix { };

  ng = pkgs.callPackage ./ng/package.nix { };
}
