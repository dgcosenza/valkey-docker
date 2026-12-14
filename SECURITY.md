# Security policy

Maintainer: Daniel G. Cosenza from FNX Labs.

## Supported versions

Only the `latest` and newest `<version>` tags are supported. The image is rebuilt daily from `debian:trixie-slim` with a full `apt-get upgrade` and the latest verified upstream Valkey release.

## Reporting a vulnerability

Open a private security advisory at
<https://github.com/dgcosenza/valkey-docker/security/advisories/new>. Please do not open a public issue for an undisclosed vulnerability.

## What this repository covers

This repository owns the packaging layer: the Dockerfile, entrypoint, healthcheck, smoke tests, CI workflow, and published tags. Vulnerabilities in Valkey itself should also be reported upstream via <https://github.com/valkey-io/valkey/security>.

## Scanning and gates

* **Trivy:** the build fails on any fixable vulnerability of **any severity** across OS packages and libraries. Full reports are attached as 90-day artifacts and SARIF results are uploaded to GitHub code scanning.
* **Grype:** runs as a blocking gate (`--only-fixed --fail-on negligible`, all severities) against the Syft SPDX SBOM, with reports archived for 90 days.
* **SBOM & Provenance:** SPDX and CycloneDX SBOMs are generated with Syft, attested with keyless Cosign OIDC, and backed by SLSA Build Level 3 provenance.
* **Least-privilege runtime:** runs as `valkey` (`999:999`) by default, with `setpriv` privilege-drop fallback if started as root to repair mounted `/data` ownership.

## Hardening recommendations

* Pin production deployments by `@sha256:<digest>`.
* Run with `read_only: true`, `cap_drop: [ALL]`, and `security_opt: [no-new-privileges:true]`.
* Keep Valkey on an internal Docker network without publishing port `6379` to untrusted hosts, and require authentication (`--requirepass` or ACLs) with `VALKEYCLI_AUTH` supplied via `.env` or Docker secrets.
