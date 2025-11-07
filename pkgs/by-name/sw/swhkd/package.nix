{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  scdoc,
  libevdev,
}:

rustPlatform.buildRustPackage rec {
  pname = "swhkd";
  version = "1.2.1";

  src = fetchFromGitHub {
    owner = "waycrate";
    repo = "swhkd";
    rev = version;
    hash = "sha256-VQW01j2RxhLUx59LAopZEdA7TyZBsJrF1Ym3LumvFqA=";
  };

  cargoHash = "sha256-RGO9kEttGecllzH0gBIW6FnoSHGcrDfLDf2omUqKxX4=";

  nativeBuildInputs = [
    pkg-config
    scdoc
  ];

  buildInputs = [
    libevdev
  ];

  postInstall = ''
      if [ -d "docs" ]; then
        mkdir -p $out/share/man/man1 $out/share/man/man5
        find docs -name "*.1" -exec cp {} $out/share/man/man1/ \; 2>/dev/null || true
        find docs -name "*.5" -exec cp {} $out/share/man/man5/ \; 2>/dev/null || true
      fi
  '';

  meta = {
    description = "Simple hotkey daemon for Wayland";
    homepage = "https://github.com/waycrate/swhkd";
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers; [ "Echinoidea" ]; 
    platforms = lib.platforms.linux;
    mainProgram = "swhkd";
  };
}
