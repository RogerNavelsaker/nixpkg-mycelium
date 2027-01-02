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
    rev = "4f55d1b15145f2fa54ce9f662f227aa6f2cc252f";
    hash = "sha256-0hkNFzxPYYkb/pteARLX3CwKxHqgKatgbsq3/zV/vSU=";
  };
in rustPlatform.buildRustPackage {
  pname = "mycelium";
  version = "0.1.0-4f55d1b1";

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
