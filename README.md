# Valkey for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/valkey-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/valkey-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/valkey-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/valkey-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/valkey-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/valkey-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/valkey-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/valkey-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/valkey-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/valkey-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/valkey-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/valkey-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18132/badge)](https://www.bestpractices.dev/projects/18132)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fvalkey%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/valkey-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fvalkey%2Fsupply-chain.json)](https://github.com/dgcosenza/valkey-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fvalkey%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/valkey-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/valkey-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/valkey-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/valkey-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/valkey-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/valkey-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/valkey-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/valkey-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/valkey-docker?label=version&logo=github)](https://github.com/dgcosenza/valkey-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/valkey-docker?label=released&logo=github)](https://github.com/dgcosenza/valkey-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/valkey-docker?logo=github)](https://github.com/dgcosenza/valkey-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/valkey?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/valkey)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/valkey/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/valkey)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/valkey-docker/pkgs/container/valkey)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/valkey-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-BSD--3--Clause-green?logo=opensourceinitiative&logoColor=white)](https://github.com/valkey-io/valkey/blob/unstable/COPYING)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/valkey-docker?logo=github)](https://github.com/dgcosenza/valkey-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Databases & Caches):** Linux Foundation open-source in-memory key-value data store (Valkey 9, BSD-licensed Redis-compatible drop-in) for caching, sessions, queues, and pub/sub with TLS.

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Valkey 9](https://valkey.io/) (Linux Foundation BSD-3-Clause in-memory key-value datastore) with OpenSSL TLS (`BUILD_TLS=yes`) and jemalloc. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/valkey`](https://hub.docker.com/r/dgcosenza/valkey)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/valkey`](https://github.com/dgcosenza/valkey-docker/pkgs/container/valkey) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/valkey`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/valkey-docker`](https://github.com/dgcosenza/valkey-docker)
- **Upstream Application:** [`valkey-io/valkey`](https://valkey.io/) (`BSD-3-Clause`)

---

## Overview

`dgcosenza/valkey` compiles official SHA-256-verified Valkey 9 source releases (checked against `valkey-io/valkey-hashes`) on **Debian 13 (`trixie-slim`)** for both `linux/amd64` and `linux/arm64`:

- **Drop-in replacement for `valkey/valkey:9` and Redis:** Preserves `/data` volume, `valkey` (`999:999`), port `6379`, `VALKEYCLI_AUTH` / `REDISCLI_AUTH` authentication, and `valkey-server` / `valkey-cli` / `valkey-sentinel` binaries - while running **non-root by default** under `tini`.
- **Rootless & read-only rootfs ready:** Verified natively on both architectures under `--read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, keyless Cosign OIDC signatures, SPDX + CycloneDX SBOMs, SLSA Build L3 provenance, and identical multi-registry digests.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Valkey | `9.2.2` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 35.3 MB, arm64: 35.8 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/valkey@sha256:02d4dfc2ee8d230deafbe039e1bae7b244920d0dd160fb785dbba55a483056d6` |
| GHCR mirror | `ghcr.io/dgcosenza/valkey@sha256:02d4dfc2ee8d230deafbe039e1bae7b244920d0dd160fb785dbba55a483056d6` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/valkey@sha256:02d4dfc2ee8d230deafbe039e1bae7b244920d0dd160fb785dbba55a483056d6` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (17 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-146838`, `CVE-2026-154739`, `CVE-2026-154740`, `CVE-2026-159452`, `CVE-2026-16742` (+7 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/valkey`), **GHCR** (`ghcr.io/dgcosenza/valkey`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/valkey`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/valkey-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `9.2.2-20261214`) | **Immutable** | Date-stamped daily rebuild pinning the Valkey release and UTC build date. |
| `sha-<short>` | **Immutable** | Packaging repository Git commit tag. |
| `<version>` (e.g. `9.2.2`) | Moving | Latest verified Debian 13 security rebuild of that Valkey release. |
| `9` | Moving | Latest verified Valkey 9.x stable build. |
| `latest` | Moving | Latest verified build tracking the newest official Valkey 9 release. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/valkey:9.2.2@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/valkey:9.2.2@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/valkey:9.2.2@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Compiled with jemalloc `lg-page=12`, smoke-tested (`--read-only --cap-drop ALL`), Dive-gated, Syft/Trivy/Grype-scanned, and Cosign-signed on native x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Compiled with jemalloc `lg-page=16`, smoke-tested (`--read-only --cap-drop ALL`), Dive-gated, Syft/Trivy/Grype-scanned, and Cosign-signed on native ARM64 runners. |

---

## Quick Start

```bash
docker run -d --name valkey \
  --restart unless-stopped \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  -v valkey_data:/data \
  -e VALKEYCLI_AUTH='change-me' \
  dgcosenza/valkey:latest \
  sh -c 'exec valkey-server --requirepass "${VALKEYCLI_AUTH}"'
```

Verify connectivity:

```bash
docker exec valkey sh -c 'valkey-cli --no-auth-warning ping'
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/valkey-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports & Volumes

| Resource | Details | Purpose |
| --- | --- | --- |
| `6379/tcp` | Internal network | Valkey RESP protocol (plain or TLS) |
| `/data` | Owner `valkey:valkey` (`999:999`) | Working directory for RDB snapshots (`dump.rdb`) and AOF logs |

### Environment Variables

| Variable | Default | Description |
| --- | --- | --- |
| `VALKEYCLI_AUTH` | *(unset)* | Password automatically used by `valkey-cli` (and healthcheck) and optionally passed to `--requirepass` |
| `REDISCLI_AUTH` | *(unset)* | Legacy alias accepted by `valkey-cli` |
| `TZ` | `UTC` | Timezone for log timestamps |
| `SKIP_DROP_PRIVS` | *(unset)* | When explicitly started as `--user 0`, skip privilege drop to `valkey` |
| `SKIP_FIX_PERMS` | *(unset)* | When explicitly started as `--user 0`, skip repairing ownership on `/data` |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
    CMD ["sh", "-c", "valkey-cli --no-auth-warning ping | grep -qx PONG"]
```

Requiring an exact `PONG` line guarantees fail-closed detection on `NOAUTH`, `WRONGPASS`, or connection errors.

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/valkey-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/valkey:latest

gh attestation verify oci://ghcr.io/dgcosenza/valkey:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/valkey-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/valkey-docker.git
cd valkey-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/valkey:local \
  .

./tests/smoke.sh dgcosenza/valkey:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/valkey-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application (Valkey):** `BSD-3-Clause` - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/valkey-docker/blob/main/THIRD-PARTY-NOTICES.md) and [upstream license](https://github.com/valkey-io/valkey/blob/unstable/COPYING).
