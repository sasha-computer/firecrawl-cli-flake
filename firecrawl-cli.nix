{
  lib,
  stdenv,
  fetchurl,
}:

let
  platform =
    {
      aarch64-darwin = "darwin-arm64";
      x86_64-darwin = "darwin-x64";
      aarch64-linux = "linux-arm64";
      x86_64-linux = "linux-x64";
    }
    .${stdenv.hostPlatform.system} or (throw "unsupported platform: ${stdenv.hostPlatform.system}");
in
stdenv.mkDerivation rec {
  pname = "firecrawl-cli";
  version = "1.19.6";

  src = fetchurl {
    url = "https://github.com/firecrawl/cli/releases/download/v${version}/firecrawl-${platform}.tar.gz";
    hash = {
      aarch64-darwin = "sha256-m1ZMG0XrW1RqITuxV6IPVDYOC9s5AGtFrHLxirNwhZI=";
      x86_64-darwin = "sha256-ptvyFFy936hSN62G9RTUWyZJjiJRxLtEh4tYu7KuXDc=";
      aarch64-linux = "sha256-dSPgupoL4ErDpBu3DsBF+HqR4m1wH0qfRp5Lh1sSvKQ=";
      x86_64-linux = "sha256-rS9kOwo9tyxgEfh4LjWKcZs9TKINTqXVES86ueNFueA=";
    }.${stdenv.hostPlatform.system};
  };

  dontUnpack = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    tar -xzf $src -C $out/bin
    mv $out/bin/firecrawl-${platform} $out/bin/firecrawl
    chmod +x $out/bin/firecrawl
    runHook postInstall
  '';

  meta = {
    description = "Command-line interface for Firecrawl";
    homepage = "https://docs.firecrawl.dev/cli";
    license = lib.licenses.isc;
    mainProgram = "firecrawl";
    platforms = [
      "aarch64-darwin"
      "x86_64-darwin"
      "aarch64-linux"
      "x86_64-linux"
    ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
}
