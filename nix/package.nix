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
    rev = "6a20baa555d3f0b1256ae841c59062f6b1efe0bd";
    hash = "sha256-pUqUJQIe3hWVJcx21+PtNNfqwR/qbWpdTDa0LWnqaT0=";
  };
in rustPlatform.buildRustPackage {
  pname = "mycelium";
  version = "0.1.0-6a20baa5";

  inherit src;

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "rhizome-0.1.0" = "sha256-Cv6e01hy2xXwmja+JpKKeTEuHseG6DnguTrIMGAKiyI=";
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
