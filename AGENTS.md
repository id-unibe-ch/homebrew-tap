# AGENTS.md

Homebrew tap of the IT Services, University of Bern (GitHub org `id-unibe-ch`).
Users install with `brew install id-unibe-ch/tap/<formula>`.

## Layout

| Path                            | Purpose                                     |
| ------------------------------- | ------------------------------------------- |
| `Formula/<name>.rb`             | One formula per file, class name = CamelCase of file name |
| `README.md`                     | User docs; lists all available formulae     |
| `tools/update-formulae`         | Bumps formulae to the latest upstream release |
| `tools/check-formula`           | brew style, audit, install, test            |
| `.github/workflows/bump.yml`    | Daily: runs `update-formulae`, opens one PR per update, starts CI |
| `.github/workflows/ci.yml`      | Runs `check-formula` on PRs (macOS arm64)   |
| `LICENSE`                       | MIT                                         |

No casks, no bottles.

## Formulae

| Formula                | Upstream                                         | Platform |
| ---------------------- | ------------------------------------------------ | -------- |
| `bildschirmuniversum`  | <https://github.com/id-unibe-ch/bildschirmUniversum> | macOS only |
| `spc`                  | <https://github.com/id-unibe-ch/spc>              | macOS arm64 only |

Formulae install prebuilt binaries from GitHub release assets (no build from source).

## Updating a formula to a new release

Automated: `bump.yml` opens a PR `bump/<name>-<version>` per new release; merge it when CI is green.
Manually:

```sh
tools/update-formulae --dry-run        # show available updates
tools/update-formulae [formula ...]    # rewrite url, version, sha256
tools/check-formula [formula ...]      # full brew checks
```

- `update-formulae` reads the old version from the release URL (or an explicit version stanza) and replaces it in `url`, so asset names must keep their pattern.
- It only writes a formula if the asset exists, downloads without auth and matches GitHub's sha256 digest.
- Dependency or platform changes are not detected: edit those by hand.
- Commit as `feat: bump <name> to X.Y.Z` (same as the bump PRs).

## Adding a formula

- Create `Formula/<name>.rb` following the existing formula's structure.
- Include `desc`, `homepage`, `license` (when available), `url` (GitHub release asset), `sha256`, `install` and a `test do` block. Omit `version` when Homebrew detects it from the URL.
- Add the install command to the "What packages are available?" section in `README.md`.
- Commit as `feat: add formula for <name>`.

## Verifying

`tools/check-formula` needs the tap to point at this checkout:

```sh
rm -rf "$(brew --repository)/Library/Taps/id-unibe-ch/homebrew-tap"
ln -s "$PWD" "$(brew --repository)/Library/Taps/id-unibe-ch/homebrew-tap"
tools/check-formula [--no-install] [formula ...]
```

`brew audit` runs without `--strict` (spc has no license yet).

## Conventions

- Commit messages: Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`).
- Changes go through pull requests against `main`.
- Only package software published by `id-unibe-ch`.
