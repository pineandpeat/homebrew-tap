# Homebrew tap for fencectl

Install the [fencectl CLI](https://github.com/pineandpeat/fencectl) on macOS or Linux. The [formula](Formula/fencectl.rb) selects an archive for Apple Silicon, Intel Mac, Linux ARM64 or Linux x64. Homebrew checks the archive against its SHA-256 digest.

For Intel Macs, prefer the `darwin_amd64.tar.gz` archive from [Releases](https://github.com/pineandpeat/fencectl/releases/latest). [Homebrew lists Intel macOS as Tier 3](https://docs.brew.sh/Support-Tiers). The [v1.4.0 tap test](https://github.com/pineandpeat/fencectl/actions/runs/51929190563/job/160554227409) passed on macOS 15 with a platform warning.

## Install and verify

```sh
brew install pineandpeat/tap/fencectl
fencectl version
brew test pineandpeat/tap/fencectl
```

The formula installs the CLI only. The test checks the version, a permitted inspection, a denied write, the absence of the test file and the bundled regression examples. Use [client verification](https://github.com/pineandpeat/fencectl/blob/main/docs/GUIDE.md#start-with-a-disposable-project) to confirm a hook actually works.

To try a decision without installing any hooks, use an empty project with the built-in policy.

```sh
fencectl check --role readonly "git status"
fencectl check --role readonly "touch notes.md"
```

The second check should exit with code 10. Neither command runs. For independent build verification, compare the matching asset in [Releases](https://github.com/pineandpeat/fencectl/releases/latest) with the [provenance instructions](https://github.com/pineandpeat/fencectl/blob/main/docs/GUIDE.md#verify-a-download).

## Upgrade

Read the [migration notes](https://github.com/pineandpeat/fencectl/blob/main/CHANGELOG.md#upgrading-to-v140) first.

```sh
brew update
brew upgrade pineandpeat/tap/fencectl
fencectl version
```

Restart the client. Review any changed hook definition and retest the operation you rely on.

## Uninstall

Remove managed hooks and plugin entries and restore any MCP settings before removing the CLI. Keep other programs installed from this tap in mind before removing the tap itself.

```sh
brew uninstall pineandpeat/tap/fencectl
```

[Usage and troubleshooting](https://github.com/pineandpeat/fencectl/blob/main/docs/GUIDE.md) · [Report a packaging problem](https://github.com/pineandpeat/fencectl/issues/new?template=bug_report.yml) · [Private security reporting](https://github.com/pineandpeat/fencectl/security/advisories/new)
