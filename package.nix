{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:

buildNpmPackage (finalAttrs: {
  pname = "ixui";
  version = "26.12.0-alpha";

  src = fetchFromGitHub {
    owner = "xlmnxp";
    repo = "ixui";
    tag = "v${finalAttrs.version}";
    hash = "sha256-z6MwvG1v+H1CkI6dN86D2ejMDCTZIIvezjd+HwbLvsU=";
  };

  npmDepsHash = "sha256-AgqomQiDQJ4Qp1SfjQjRcNx39DWsNMOTuab0mi0zzcw=";

  postPatch = ''
    # No .git directory in the source tree, so bake the tagged commit into the
    # build info instead of letting git rev-parse fail at build time.
    substituteInPlace vite.config.ts \
      --replace-fail "git rev-parse --short HEAD" "echo fac257a"
  '';

  installPhase = ''
    runHook preInstall

    # incusd reads INCUS_UI as a directory of static files served under /ui/.
    mkdir -p $out
    cp -r dist/. $out/

    runHook postInstall
  '';

  meta = {
    description = "Incus web UI with a Proxmox soul and an ESXi skeleton";
    homepage = "https://github.com/xlmnxp/ixui";
    license = lib.licenses.asl20;
    platforms = lib.platforms.linux;
  };
})
