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
    rev = "342f20c53d5ceac3ce6e6974d566aa8da67df64f";
    hash = "sha256-mvQN9O2WszZNWp0vcjjQaxe8UA2+inI2Jz68miLF0sM=";
  };
in rustPlatform.buildRustPackage {
  pname = "mycelium";
  version = "0.1.0-342f20c5";

  inherit src;

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "rhizome-0.1.0" = "sha256-JAcQPrMbQnxtHdPHMZTfaAinzIy+HXbPMYAPPqvLBhg=";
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
