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
    rev = "e0ad5f5dc9033f244b5b102e91a7fd7e2c936cf1";
    hash = "sha256-1J5++7+4pj/Etqoc6OmZpwE25Ykqp7O1hbU+rhDsMoA=";
  };
in rustPlatform.buildRustPackage {
  pname = "mycelium";
  version = "0.1.0-e0ad5f5d";

  inherit src;

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "rhizome-0.1.0" = "sha256-iX8CoDtyl94+D9LRquoqvUvVm8HzI/0nXltDaSJVNyo=";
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
