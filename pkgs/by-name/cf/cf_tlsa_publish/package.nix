{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  aws-lc,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "cf_tlsa_publish";
  version = "0.0.1-unstable-2026-12-21";

  src = fetchFromGitHub {
    owner = "oynqr";
    repo = "cf_tlsa_publish";
    rev = "f03b7d4a6a9ff34061723d6d7245e5375115c90f";
    hash = "sha256-VlK80ha8BMlbhFrePvixS8pemMfAPP2jxMs7vuNFaAo=";
  };

  cargoHash = "sha256-zmc+rcpKI1xMvrEs47+x4lfg/ZGta6dNeR88XqnXFOM=";

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ aws-lc ];

  meta = {
    description = "Small program to facilitate publishing TLSA records to Cloudflare";
    homepage = "https://github.com/oynqr/cf_tlsa_publish";
    license = lib.licenses.agpl3Plus;
    maintainers = with lib.maintainers; [ oynqr ];
    mainProgram = "cf_tlsa_publish";
  };
})
