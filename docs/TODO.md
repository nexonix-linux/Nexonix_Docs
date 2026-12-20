# TODO

Steps only the owner can do come first.

## Owner

- [x] Create the GitHub repository `Nexonix_Docs` and push `main` (and `dev`).
- [x] Settings > Pages > Source: GitHub Actions.
- [x] Create a signing key without a passphrase and store the private part as the secret `GPG_PRIVATE_KEY` (Settings > Secrets and variables > Actions). Keep a backup of the key outside GitHub: without it, installed systems cannot trust new packages.
  `gpg --batch --passphrase '' --quick-generate-key "Nexonix Linux Archive <nobody@nexonix.invalid>" rsa4096 sign never` then `gpg --armor --export-secret-keys`
- [x] Owner of the repositories: the organisation `nexonix-linux`, so the site is `https://nexonix-linux.github.io/Nexonix_Docs/`.
- [x] Push a release of Nexonix_Welcome (merge `dev` into `main`; the pipeline tags and publishes `v0.1.0`).

## feat: publish packages

- [x] feat: run the Pages workflow and check the repository
  - Do: run the workflow by hand after the steps above; open the site; on a Debian 13 VM add the source as shown on the page and install `nexonix-welcome`.
  - Done when: `apt update` shows no signature errors and the package installs.
  - Check: `sudo apt update && apt policy nexonix-welcome` on the VM
  - Result: the workflow is green and the site, `InRelease` and the key are online; apt accepted the signature in an isolated test and the ISO installed `nexonix-welcome` from the repository. Installing on a running system is not tried yet.

- [ ] feat: add Nexonix Photos to the repository
  - Do: `nexonix-linux/Nexonix_Photo` is in `apps.txt` and the page lists it. Run the Pages workflow by hand (or merge `dev` into `main`) so the release `.deb` is published.
  - Done when: `apt install nexonix-photos` works from the published repository.
  - Check: `sudo apt update && apt policy nexonix-photos` on the VM

- [ ] feat: add Nexonix Clipboard to the repository
  - Do: give Nexonix_Clipboard the standard release pipeline (`ci` skill) so its release has a `.deb`; add `nexonix-linux/Nexonix_Clipboard` to `apps.txt`; update the page text.
  - Done when: `apt install nexonix-clipboard` works.
  - Check: same as above

## feat: ship the repository in the ISO

- [x] feat: add the `nexonix-archive-keyring` package to Nexonix_Linux
  - Do: package the public key and a deb822 `.sources` file for the site; add it to the ISO list; give Nexonix_Linux a release pipeline that publishes `nexonix-branding` and `nexonix-installer-config` so they can join `apps.txt`; then drop the sibling-folder build in `Nexonix_Linux/packages/build.sh`.
  - Result: `nexonix-archive-keyring` and the ISO change are done in Nexonix_Linux; the release pipeline for `nexonix-branding` and `nexonix-installer-config` and the `apt upgrade` check are left.
  - Done when: an installed Nexonix system gets `nexonix-welcome` updates through `apt upgrade`.
  - Check: bump the Welcome version, wait for the workflow, run `apt upgrade` in the VM
