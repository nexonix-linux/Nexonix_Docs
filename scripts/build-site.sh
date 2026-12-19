#!/bin/sh
# Builds public/: the site and the signed APT repository for Pages. Needs reprepro, gnupg and gh.
# Env: GPG_PRIVATE_KEY (armored secret key without passphrase), SITE_URL, DEBS_DIR (local .deb files instead of the latest releases)
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
out=$root/public
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
: "${GPG_PRIVATE_KEY:?GPG_PRIVATE_KEY is not set}"
: "${SITE_URL:?SITE_URL is not set}"

export GNUPGHOME=$work/gnupg
mkdir -m 700 "$GNUPGHOME"
printf '%s\n' "$GPG_PRIVATE_KEY" | gpg --batch --quiet --import
key=$(gpg --list-secret-keys --with-colons | awk -F: '/^fpr/ {print $10; exit}')

mkdir "$work/debs"
if [ -n "${DEBS_DIR:-}" ]; then
	cp "$DEBS_DIR"/*.deb "$work/debs/"
else
	grep -v '^#' "$root/apps.txt" | while read -r repo; do
		[ -n "$repo" ] && gh release download --repo "$repo" --pattern '*.deb' --dir "$work/debs" --clobber
	done
fi

mkdir -p "$work/apt/conf"
cat > "$work/apt/conf/distributions" <<DIST
Origin: Nexonix
Label: Nexonix
Codename: trixie
Architectures: amd64
Components: main
Description: Nexonix Linux packages
SignWith: $key
DIST
for deb in "$work"/debs/*.deb; do
	reprepro -b "$work/apt" includedeb trixie "$deb"
done

rm -rf "$out"
mkdir -p "$out/apt"
cp -r "$root/site/." "$out/"
cp -r "$work/apt/dists" "$work/apt/pool" "$out/apt/"
gpg --export "$key" > "$out/nexonix-archive-keyring.gpg"
sed -i "s|@SITE_URL@|$SITE_URL|g" "$out/index.html"
touch "$out/.nojekyll"
