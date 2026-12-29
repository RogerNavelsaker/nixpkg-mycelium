{ lib
, rustPlatform
, fetchFromGitHub
, installShellFiles
, pkg-config
, zstd
}:

let
  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "mycelium";
    rev = "170ac36ad199e9673eaf9e0ae908edc628afcb84";
    hash = "sha256-Wg3awxs5aXPPuT1TQo5M0nJByp0nOhH5QYLUM6o6xCI=";
  };
in rustPlatform.buildRustPackage {
  pname = "mycelium";
  version = "0.1.0";

  inherit src;

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "rhizome-0.1.0" = "sha256-gNTuoKKe6aTv1LgkJCQzFjXNmBkoEESZ/haTCPnm4h8=";
    };
  };

  nativeBuildInputs = [ installShellFiles pkg-config ];
  buildInputs = [ zstd ];

  postInstall = ''
    installShellCompletion --cmd mycelium \
      --bash <($out/bin/mycelium completions bash) \
      --zsh <($out/bin/mycelium completions zsh) \
      --fish <($out/bin/mycelium completions fish)
  '';

  meta = with lib; {
    description = "Deterministic concept co-occurrence graph over Turso and Rhizome";
    homepage = "https://github.com/RogerNavelsaker/mycelium";
    license = licenses.mit;
    mainProgram = "mycelium";
    platforms = platforms.linux ++ platforms.darwin;
  };
}
