# Nexonix Docs

The website and the signed APT package repository of Nexonix, published on GitHub Pages.

## Overview

Each Nexonix app builds its own `.deb` and publishes it as a GitHub Release. This repository collects the latest release of every app listed in `apps.txt`, builds a signed APT repository for Debian 13 and deploys it together with a small static site. The workflow runs on every push to `main`, every night and on demand, so the apps need no tokens and no dispatch step.

The repository URL is baked into every Nexonix Linux ISO, so it must not change: `https://nexonix-linux.github.io/Nexonix_Docs/`.

## Features

- Static site with a short description of Nexonix, its apps and how to add the package repository
- APT repository under `/apt/` for suite `trixie`, component `main`, architecture `amd64`, with a signed `InRelease`
- Public signing key at `/nexonix-archive-keyring.gpg`
- Only the latest release of each app is published, so the pool holds one version per package
- No binaries in git: packages live in the releases of the app repositories

## Technologies Used

- [GitHub Pages](https://pages.github.com/) and GitHub Actions for deployment
- [reprepro](https://wiki.debian.org/DebianRepository/SetupWithReprepro) to build the APT repository
- [GnuPG](https://gnupg.org/) to sign it
- [GitHub CLI](https://cli.github.com/) to download release assets
- Plain HTML and CSS, POSIX shell

## Project Structure

```
site/                 static pages (@SITE_URL@ is replaced at build time)
apps.txt              repositories whose latest release .deb is published, one owner/repo per line
scripts/build-site.sh builds public/: the site and the signed APT repository
.github/workflows/    pages.yml, the build and deploy workflow
docs/                 SPEC and TODO
```

## Getting Started

1. Enable Pages for the repository with the source "GitHub Actions".
2. Create a signing key without a passphrase and add its armored private part as the secret `GPG_PRIVATE_KEY`; the steps are in [docs/TODO.md](docs/TODO.md). Keep a backup of the key outside GitHub.
3. Run the "Pages" workflow. The site and the repository appear at `https://nexonix-linux.github.io/Nexonix_Docs/`.

To build locally in Debian or WSL2 (needs `reprepro`, `gnupg` and `gh`):

```
GPG_PRIVATE_KEY="$(gpg --armor --export-secret-keys)" \
SITE_URL=https://example.github.io/Nexonix_Docs \
DEBS_DIR=<dir with .deb files> \
sh scripts/build-site.sh
```

The result is in `public/`, which is generated and not committed.

## Usage

To publish a new app, add its `owner/repo` line to `apps.txt`. To publish a new version, create a release with a `.deb` in the app repository; the next run of the workflow (at most a day later, or by hand) picks it up.

## License & Community Guidelines

- [License](LICENSE) — project license.
- [Code of Conduct](CODE_OF_CONDUCT.md) — expected behavior for contributors.
- [Contributing Guide](CONTRIBUTING.md) — how to help the project.
- [Security Policy](SECURITY.md) — reporting security issues.
