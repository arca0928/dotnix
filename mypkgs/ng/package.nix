{
  buildGoModule,
  fetchFromGitHub,

  sdl3,
  freetype,
  fontconfig,
  go,
  pkg-config,
  ...
}:
let
  version = "0.12.0";
in
buildGoModule {
  inherit version;
  pname = "ng";

  src = fetchFromGitHub {
    owner = "Shougo";
    repo = "ng";
    rev = "v${version}";
    hash = "sha256-igPZYgQcwaD0Wm9X5Lrq+hPs7Fm/npYWl8HqaoInztw=";
  };

  vendorHash = null;

  buildInputs = [
    sdl3
    freetype
    fontconfig
    go
  ];

  nativeBuildInputs = [
    pkg-config
  ];

  postInstall = ''
    install -Dm 644 assets/ng.desktop \
        "$out/share/applications/ng.desktop"

    mkdir -p "$out/share/icons"
    cp -R assets/icons/hicolor "$out/share/icons/"
  '';
}
