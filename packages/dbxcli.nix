{
  buildGoModule,
  fetchFromGitHub,
  lib,
}:
buildGoModule rec {
  pname = "dbxcli";
  version = "3.8.3";

  src = fetchFromGitHub {
    owner = "dropbox";
    repo = "dbxcli";
    tag = "v${version}";
    hash = "sha256-3xOQGgbz9B7PAI7TBBfyqIfdVwQ2AcC6qVp5d+gByxg=";
  };

  vendorHash = "sha256-6S3qkd0dM5ZoWK3ghjQ50AYWm+cAUa3ok/r3bbcatF8=";

  ldflags = [
    "-s"
    "-w"
    "-X main.version=${version}"
  ];

  meta = {
    description = "Command-line client for Dropbox";
    homepage = "https://github.com/dropbox/dbxcli";
    license = lib.licenses.asl20;
    mainProgram = "dbxcli";
  };
}
