# Nexonix Docs

The website and the APT package repository of Nexonix, published on GitHub Pages.

## Overview

Each Nexonix app builds its own `.deb` and publishes it as a GitHub Release. This repository collects the latest releases listed in `apps.txt`, builds a signed APT repository for Debian 13 and deploys it together with a small site. It runs on every push to `main`, every night and on demand, so the apps need no tokens and no dispatch step.

## Project Structure

```
site/                 static pages
apps.txt              repositories whose latest release .deb is published
scripts/build-site.sh builds public/: the site and the signed APT repository
docs/                 SPEC and TODO
```

## Getting Started

1. Create the repository on GitHub and enable Pages with the source "GitHub Actions".
2. Add the secret `GPG_PRIVATE_KEY` (an armored signing key without a passphrase); the steps are in [docs/TODO.md](docs/TODO.md).
3. Run the "Pages" workflow. The site and the repository appear at `https://<owner>.github.io/Nexonix_Docs/`.

To try the build locally, see Commands in [AGENTS.md](AGENTS.md).
