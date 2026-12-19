# Nexonix Docs

The Nexonix website and APT package repository, published on GitHub Pages. Details: docs/SPEC.md, plan: docs/TODO.md. Project-wide context: ../PRODUCT.md and ../ROADMAP.md.

## Commands
- Build locally (Debian or WSL2, needs `reprepro`, `gnupg`, `gh`): `GPG_PRIVATE_KEY="$(gpg --armor --export-secret-keys)" SITE_URL=https://example.github.io/Nexonix_Docs DEBS_DIR=<dir with .deb files> sh scripts/build-site.sh`; the result is in `public/`.
- The real build runs in `.github/workflows/pages.yml`.

## Layout
- `site/` static pages (`@SITE_URL@` is replaced at build time)
- `apps.txt` GitHub repositories whose latest release `.deb` goes into the repository, one `owner/repo` per line
- `scripts/build-site.sh` downloads the `.deb` files, builds and signs the APT repository, assembles `public/`

## Conventions
- Binaries are never committed: `public/` is generated and ignored; packages live in the release of each app.
- The signing key is the secret `GPG_PRIVATE_KEY`; it never enters the repository.
- `main` is merged only by the user, or when the user asks. Work happens on `type/description` branches cut from `dev` and merged back into `dev`.
- Release pipelines of the apps use the `ci` skill template; this repository only deploys.
- Code, comments and page text in English. Default: no comments.
