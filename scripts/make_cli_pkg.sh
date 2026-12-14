#!/bin/zsh
# Builds the installer package for the command bleistift (cli/), signs it with the Developer ID
# Installer certificate, has Apple notarize it, and staples the ticket:
# build/cli/Bleistift-Command-Line-Tool.pkg
#
# The version is VERSION= in cli/bleistift; it must match BleistiftCommandLineToolVersion in
# Config/Info.plist, which tells Bleistift which version to offer. Each version is published as
# the GitHub release cli-<version>, with the package under this name (CommandLineTool.swift).
#
# Notarization uses the keychain profile bleistift-notary (xcrun notarytool store-credentials).
# --unsigned builds the package only, for a look at it without Apple.
set -euo pipefail
cd "${0:A:h}/.."

identity="Developer ID Installer: Stefan Radermacher (U9ZC2QN877)"
profile=bleistift-notary
name=Bleistift-Command-Line-Tool.pkg

version=$(sed -n 's/^VERSION=//p' cli/bleistift)
expected=$(plutil -extract BleistiftCommandLineToolVersion raw Config/Info.plist)
if [[ "$version" != "$expected" ]]; then
    echo "cli/bleistift hat Version $version, Config/Info.plist erwartet $expected." >&2
    exit 1
fi

work=build/cli
rm -rf "$work"
mkdir -p "$work/root/usr/local/bin" "$work/packages" "$work/scripts" "$work/resources"

# The command itself, with the version note written after installing.
install -m 755 cli/bleistift "$work/root/usr/local/bin/bleistift"
for part in command short; do
    mkdir -p "$work/scripts/$part"
    sed "s/@VERSION@/$version/g" "cli/package/scripts/$part/postinstall" > "$work/scripts/$part/postinstall"
    chmod 755 "$work/scripts/$part/postinstall"
done
pkgbuild --quiet --root "$work/root" --install-location / --ownership recommended \
    --identifier com.stefanradermacher.bleistift.cli --version "$version" \
    --scripts "$work/scripts/command" "$work/packages/command.pkg"
pkgbuild --quiet --nopayload \
    --identifier com.stefanradermacher.bleistift.cli.b --version "$version" \
    --scripts "$work/scripts/short" "$work/packages/short.pkg"

cp -R cli/package/resources/ "$work/resources/"
sed "s/@VERSION@/$version/g" cli/package/distribution.xml > "$work/distribution.xml"
productbuild --quiet --distribution "$work/distribution.xml" --resources "$work/resources" \
    --package-path "$work/packages" "$work/unsigned.pkg"

if [[ "${1:-}" == --unsigned ]]; then
    mv "$work/unsigned.pkg" "$work/$name"
    echo "Ungesigniert gebaut: $work/$name (Version $version)"
    exit 0
fi

productsign --sign "$identity" "$work/unsigned.pkg" "$work/$name" >/dev/null
rm "$work/unsigned.pkg"
echo "Signiert, wird jetzt notarisiert …"
xcrun notarytool submit "$work/$name" --keychain-profile "$profile" --wait
xcrun stapler staple -q "$work/$name"
spctl --assess --type install -v "$work/$name"
echo "Fertig: $work/$name (Version $version)"
