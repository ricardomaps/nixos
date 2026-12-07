{
  stdenvNoCC,
  fetchzip,
  installFonts,
}:
stdenvNoCC.mkDerivation (self: {
  pname = "openmono";
  version = "1.001";

  src = fetchzip {
    url = "https://github.com/anomalyco/openmono/releases/download/v${self.version}/OpenMonoNerd-${self.version}.zip";
    hash = "sha256-8QToVwuB2zH2OTFLUs82SHi3nuwiEfqCsk2iAjvZUbU=";
    stripRoot = false;
  };

  nativeBuildInputs = [ installFonts ];
  dontInstallWebfonts = true;

  postInstall = ''
    installFont ttf $out/share/fonts/ttf
  '';
})
