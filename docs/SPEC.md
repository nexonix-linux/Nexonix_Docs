# Nexonix Docs

## Goal
One public place for Nexonix: a small website and a signed APT repository, both on GitHub Pages, fed by the releases of the app repositories. Finished for this round = a tag in Nexonix_Welcome produces a release, this repository publishes it, and `apt install nexonix-welcome` works from the published repository.

## Features
- Static site, one page: the Nexonix mark, Nexonix Theme with its tokens, the apps, how to add the package repository, the install image placeholder and a link to every repository. Colours are a manual copy of `../Nexonix_Theme/tokens.json` (dark by default, light by the system scheme); the font is Archivo, self-hosted in `site/fonts/`.
- APT repository under `/apt/`: suite `trixie`, component `main`, architecture `amd64`, signed `InRelease`; the public key is `/nexonix-archive-keyring.gpg`.
- Only the latest release of each app in `apps.txt` is published, so the pool holds one version per package.
- The workflow runs on push to `main`, every night and by hand, pulls the newest releases and redeploys. Apps need no token or dispatch.

## Out of scope
- Other suites or architectures, old package versions, a package search page.
- Per-app documentation pages (added when an app needs them).
- Publishing the ISO (it stays in the Releases of Nexonix_Linux; the site only links to it).
- The `nexonix-archive-keyring` package that installs the key and source into the ISO (a task in Nexonix_Linux).

## Technical decisions
- Plain HTML and CSS, no generator, until there is a second page.
- `reprepro` builds the repository; the signing key has no passphrase and lives only in the secret `GPG_PRIVATE_KEY`.
- The site is deployed as a Pages artifact built in the workflow, so no binaries are stored in git.
- The repository URL is baked into every ISO, so it must not change: it is `https://nexonix-linux.github.io/Nexonix_Docs/` (organisation `nexonix-linux`).

## Current state
Scripts and the page exist; the build was tested locally with a throwaway key and the `.deb` files of Nexonix_Linux. Nothing has run on GitHub yet.
