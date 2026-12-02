{
  delib,
  host,
  mypkgs,
  ...
}:
delib.module {
  name = "programs.ng";
  options = delib.singleEnableOption host.guiFeatured;

  home.ifEnabled.home.packages = [
    mypkgs.ng
  ];
}
