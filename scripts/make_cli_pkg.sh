#!/bin/zsh
# Builds the installer package for the command bleistift, signs it with the Developer ID
# Installer certificate, has Apple notarize it, and staples the ticket:
# build/cli/bleistift-cli-helper.pkg
#
# The command itself (Resources/bleistift) comes with the app; the package only links it into
# /usr/local/bin, which a sandboxed app may not do. So the package rarely changes: only then does
# version below go up, with a new GitHub release bleistift-cli-helper-<version> holding the package under this
# name, and CommandLineTool.packageRelease in the app pointing to it.
#
# Notarization uses the keychain profile bleistift-notary (xcrun notarytool store-credentials).
# --unsigned builds the package only, for a look at it without Apple.
set -euo pipefail
cd "${0:A:h}/.."

identity="Developer ID Installer: Stefan Radermacher (U9ZC2QN877)"
profile=bleistift-notary
name=bleistift-cli-helper.pkg
version=1

work=build/cli
rm -rf "$work"
mkdir -p "$work/packages" "$work/scripts" "$work/resources"

# Both parts only run a script: one links the command, the other adds the short command b.
for part in command short; do
    mkdir -p "$work/scripts/$part"
    install -m 755 "cli/package/scripts/$part/postinstall" "$work/scripts/$part/postinstall"
done
pkgbuild --quiet --nopayload \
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
