# macOS release verification

The updater test jobs verify Developer ID signatures before running installed
binaries, on both Apple Silicon and Intel. Publication depends on all test jobs.
The required Team ID is `2VLHJGU477`; identifiers and inclusive cutovers are:

| Binary | Identifier | First release requiring verification |
| --- | --- | --- |
| teams | com.aberoham.teams-cli | 0.7.1-alpha.3 |
| entra | com.aberoham.entra | 0.1.1 |
| olk | com.aberoham.olk | 1.14.1-alpha.2 |
| purview | com.aberoham.purview | every release |
| spo | com.aberoham.spo | every release |
| paflow | com.aberoham.paflow | every release |

Each release from its cutover also needs an online notarization ticket, checked with
`codesign --verify --strict --check-notarization`. A network failure or missing
ticket blocks publication. The generated olk cask keeps quarantine from the
cutover onward.

From 0.7.0, entra's macOS archives carry the executable inside a signed and
stapled `Entra.app`, whose embedded provisioning profile authorises keychain
entitlements, with `bin/entra` as a relative link into it. The formula installs
the whole bundle under its prefix and links `bin/entra` to the executable; an
archive without the bundle, from an earlier release, installs as before. The
gate runs on the linked executable, which `codesign` verifies as the bundle's
main executable.

Older versions intentionally remain available for explicit rollback, with the
legacy olk quarantine hook preserved. Scheduled updates cannot downgrade the
version. The signature gate does not authenticate Linux or Windows artifacts;
the source repository's release controls remain necessary for those assets.

The gate proves the binary's signing identity, not that its code is harmless.
Protect the tap's workflows and source release authorization. A user with write
access to this tap could otherwise bypass the updater by editing recipes.

Both Teams formulas use the same gate. For `teams-cli` the version checked is
upstream's `vX.Y.Z`, not the `upstream-vX.Y.Z` release tag, because that is
what the binary reports. Every mirrored `teams-cli` release, and every
`teams-cli-next` release from 0.8.1-alpha.1, also carries a build provenance
attestation. The test jobs run `gh attestation verify` on the downloaded
archive before publishing, requiring the fork's `release.yml` as the signer;
older fork prereleases remain installable for rollbacks without that check.

Every `purview` release carries a build provenance attestation too. Its
updater runs `brew fetch`, then `gh attestation verify` on the fetched
archive, requiring the source repository's `release.yml` as the signer and the
release tag as the source ref. Only then does it install the archive, check
the macOS signature and run the binary.
