# Product

<!-- impeccable:product-schema 1 -->

Site-level record for Nexonix_Docs. The project-wide record is `../PRODUCT.md`; this file only adds what the website needs.

## Platform

web

## Stack

Static HTML and CSS in `site/`, no generator and no build step beyond `@SITE_URL@` replacement; one page with sections. Deployed to GitHub Pages by `.github/workflows/pages.yml`. Page text in English.

## Users

First-time visitors, mostly people judging the work from a link: someone who found the GitHub organisation, a reader of the author's portfolio, a Debian or GNOME user curious about a themed desktop. A smaller group wants to add the APT repository and install an app. The author is the daily user of everything described.

## Product Purpose

The one public place for Nexonix. A visitor should understand within seconds that Nexonix is a Debian-based GNOME desktop where system, theme, icons and apps are designed as one piece, then either follow the links to the repositories or add the signed APT repository and install an app. Success: the visitor understands the project and goes into a repository, or installs a package.

## Positioning

One person designs the whole desktop (distribution, theme, apps) in one visual language, instead of a stock GNOME with a wallpaper change. The site is itself built from the same theme tokens.

## Operating Context

- The site doubles as the host of the signed APT repository (`/apt/`, suite `trixie`, component `main`, `amd64`) and the public key `/nexonix-archive-keyring.gpg`. The repository URL is baked into every ISO and must not change: `https://nexonix-linux.github.io/Nexonix_Docs/`.
- Packages come from the latest release of each repository listed in `apps.txt`; the site is rebuilt on push to `main`, nightly and by hand.

## Capabilities and Constraints

- Public repositories in the GitHub organisation `nexonix-linux`: Nexonix_Linux (distribution), Nexonix_Theme (v0.3.0), Nexonix_Welcome (v0.1.0), Nexonix_Photo (v0.1.0), Nexonix_Clipboard (v0.1.0), Nexonix_Docs (this site). The Photo and Theme repositories have no GitHub description yet.
- Apps in the APT repository: nexonix-welcome, nexonix-photos. Clipboard is not in it yet (it also runs on Windows; its Linux Wayland path is planned, not working). Nexonix Welcome needs `nexonix-branding`, which is not in the repository, so it does not install on plain Debian.
- The ISO is not published. Until it exists the site shows a placeholder for it, never a download link or a size, date or checksum.
- No stable release, no users, no benchmarks. Nothing about adoption or performance may be claimed.

## Brand Commitments

- Name: Nexonix; the distribution is Nexonix Linux; apps are "Nexonix <Role>".
- Palette: the tokens of `../Nexonix_Theme/tokens.json` (dark first, light variant). The site follows the system colour scheme.
- App icons exist as SVG in each app repository (`assets/icon/icon.svg` in Welcome, Photo, Clipboard and Linux). Theme and Docs have no icon.
- Debian trademark: "based on Debian" is fine, Debian's name and logo are not the project's own.

## Evidence on Hand

- Four SVG icons (Linux, Welcome, Photo, Clipboard), six repositories with short descriptions, the Theme token set and its documented contrast ratios (dark: text 16:1, muted 6.2:1, accent 10.9:1 on bg).
- No screenshots of the desktop or apps yet; none may be invented.

## Product Principles

1. One system, not a collection: the site must look like it belongs to the theme it describes.
2. Honest about state: early, one-person, unfinished parts are said plainly (ISO not ready, Clipboard not packaged).
3. Links before claims: every statement points to a repository a visitor can open.
4. Small to maintain: one static page, no framework, no build step.
