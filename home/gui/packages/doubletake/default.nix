{
  lib,
  buildGoModule,
  fetchFromGitHub,
  pkg-config,
  makeWrapper,
  fdk_aac,
  gst_all_1,
  pipewire,
}:

let
  gstPluginPath = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-ugly
    gst_all_1.gst-libav
    pipewire
  ];
in
buildGoModule rec {
  pname = "doubletake";
  version = "0.7.0";

  src = fetchFromGitHub {
    owner = "omarroth";
    repo = "doubletake";
    tag = "v${version}";
    hash = "sha256-X2fQQxiel4IYOGaRNG0cS6XwXAzZkJ72tu0q6hlHVhU=";
  };

  vendorHash = "sha256-XOUpy/2uNOSMgAmxc7ZcjXWKn90Owswm+buAoZSaE54=";

  nativeBuildInputs = [
    pkg-config
    makeWrapper
  ];

  buildInputs = [
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    fdk_aac
  ];

  tags = [ "fdk_aac" ];
  subPackages = [ "./cmd/doubletake" ];

  ldflags = [
    "-X"
    "doubletake/internal/version.Version=${version}"
  ];

  postInstall = ''
    install -Dm644 man/man1/doubletake.1 $out/share/man/man1/doubletake.1
    install -Dm644 completions/doubletake.bash $out/share/bash-completion/completions/doubletake
    install -Dm644 LICENSE $out/share/licenses/doubletake/LICENSE
    install -Dm644 COPYING.GPL $out/share/licenses/doubletake/COPYING.GPL
    mkdir -p $out/lib/systemd/user
    substitute systemd/doubletake.service.in $out/lib/systemd/user/doubletake.service \
      --replace-fail "@bindir@" "$out/bin"

    wrapProgram $out/bin/doubletake \
      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${gstPluginPath}" \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ fdk_aac ]}" \
      --prefix PATH : "${lib.makeBinPath [ gst_all_1.gstreamer ]}"
  '';

  meta = {
    description = "AirPlay sender for Linux, macOS and Windows";
    homepage = "https://github.com/omarroth/doubletake";
    license = lib.licenses.lgpl3Plus;
    platforms = lib.platforms.linux;
    mainProgram = "doubletake";
  };
}
