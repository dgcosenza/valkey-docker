# Changelog

All notable changes to `dgcosenza/valkey` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [9.2.2] - 2026-12-14

### Automated Daily Build
- Verified components: Valkey `9.2.2`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (11 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/valkey@sha256:5699408d0795cbfef5e817ca782ff8f1a0255d8c89856a43ea03f28a0b5fd738` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
