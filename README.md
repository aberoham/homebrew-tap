# Aberoham's Homebrew tap

A personal distribution point for command-line tools I contribute to or maintain.
This tap is independent of the upstream projects' official release channels.

## Distribution status

| Tool | Intended package | Status |
| --- | --- | --- |
| Microsoft Teams | `aberoham/tap/teams-cli` | Switching to upstream [osodevops/ms-teams-cli](https://github.com/osodevops/ms-teams-cli) stable releases, rebuilt from upstream's source and signed, notarized and attested by [aberoham/ms-teams-cli](https://github.com/aberoham/ms-teams-cli); carries 0.7.1-alpha.3 until the first mirrored release is published |
| Microsoft Teams, prereleases | `aberoham/tap/teams-cli-next` | Available; follows prereleases of [aberoham/ms-teams-cli](https://github.com/aberoham/ms-teams-cli) `next`. Conflicts with `teams-cli`: both install `teams` |
| Microsoft Outlook (`olk`) | `aberoham/tap/olk` (macOS cask) | Switching to upstream [rlrghb/olkcli](https://github.com/rlrghb/olkcli) stable releases, rebuilt from upstream's source and signed, notarized and attested by [aberoham/olkcli](https://github.com/aberoham/olkcli); carries 1.15.2-alpha.2 until the first mirrored release is published |
| Microsoft Outlook, prereleases | `aberoham/tap/olk-next` (macOS cask) | Available; follows prereleases of [aberoham/olkcli](https://github.com/aberoham/olkcli) `next`. Conflicts with `olk`: both install `olk` |
| Microsoft Entra (`entra`) | `aberoham/tap/entra` | Available; follows stable releases of [aberoham/ms-entra-cli](https://github.com/aberoham/ms-entra-cli) |
| Microsoft Purview eDiscovery (`purview`) | `aberoham/tap/purview` | Follows stable releases of [aberoham/ms-purview-cli](https://github.com/aberoham/ms-purview-cli) from its first release |
| Microsoft SharePoint (`spo`) | `aberoham/tap/spo` | Follows stable releases of [aberoham/ms-spo-cli](https://github.com/aberoham/ms-spo-cli); a pre-release is published by name until the first stable one |
| Microsoft Power Automate (`paflow`) | `aberoham/tap/paflow` | Follows stable releases of [aberoham/ms-powerautomate-cli](https://github.com/aberoham/ms-powerautomate-cli); a pre-release is published by name until the first stable one |

`teams-cli-next` and `olk-next` distribute my tested integration builds;
`teams-cli` and `olk` distribute upstream's releases, rebuilt from upstream's
own source. Entra follows my own stable releases. Switch channels with
`brew uninstall teams-cli && brew install aberoham/tap/teams-cli-next`, or
`brew uninstall --cask olk && brew install --cask aberoham/tap/olk-next`, or
the reverse. See the [distribution plan](docs/distribution-plan.md) for
packaging, versioning, upgrades and implementation status.

## Using this tap

```sh
brew install aberoham/tap/teams-cli        # or aberoham/tap/teams-cli-next
brew install --cask aberoham/tap/olk       # or aberoham/tap/olk-next
brew install aberoham/tap/entra
brew install aberoham/tap/purview
brew install aberoham/tap/spo
brew install aberoham/tap/paflow
```

`purview` arrives with the first release of
[aberoham/ms-purview-cli](https://github.com/aberoham/ms-purview-cli). Until
then the tap has no `Formula/purview.rb` and that install fails; the updater
creates the formula when it publishes the first release.

`spo` and `paflow` work the same way: the formula appears once the updater has published a
first release. While there are only pre-releases, that takes a run by hand with
the tag: `gh workflow run update-spo-formula.yml -f tag=vX.Y.Z-rc.N`, or the same with
`update-paflow-formula.yml`.

Use fully qualified package names when selecting this tap; that also trusts the
one package under Homebrew's tap trust rules. Installing from here does not
replace a tool already installed from another tap: uninstall that one first.
Afterwards check `command -v` for the tool, since an older copy elsewhere on
`PATH` can still run first.

## Signed macOS releases

From the cutover versions listed in `scripts/macos-release-policy.rb`, macOS binaries are
Developer ID signed by `2VLHJGU477` and notarized by Apple. The updater
workflows refuse to publish a release whose installed binary fails that check.
[docs/macos-release-verification.md](docs/macos-release-verification.md) describes the gate.
[docs/signing-a-new-project.md](docs/signing-a-new-project.md) walks through adding signing
to another project you create or fork.

## License

MIT — see [LICENSE](LICENSE).
