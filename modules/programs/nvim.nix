{
  delib,
  inputs,
  host,
  pkgs,
  ...
}:
delib.module {
  name = "programs.nvim";
  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    home.packages = [
      inputs.nvim-config.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
