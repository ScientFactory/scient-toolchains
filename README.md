# Scient toolchains

This repository mirrors unmodified third-party installers for Scient development
and continuous integration. For the Scient app itself, see
[Scient Desktop](https://github.com/ScientFactory/scient-desktop).

## LibreOffice 26.2.4.2

The [pinned inventory](https://github.com/ScientFactory/scient-toolchains/blob/main/libreoffice-26.2.4.2.txt) records SHA-256, byte size and
original URL for each installer. It comes from the [Scient Desktop manifest](https://github.com/ScientFactory/scient-desktop/blob/fa41f595979afd6b482132468efd0bf6ce071079/apps/server/src/scient/documents/docxJob/officeToolchainManifest.ts).
The [releases page](https://github.com/ScientFactory/scient-toolchains/releases)
lists available mirrors. Verify every download against the original pins.

This is an independent mirror. LibreOffice is a project of The Document Foundation.
The original [license terms](https://www.libreoffice.org/licenses/) and accompanying
notices apply. The [source archive](https://downloadarchive.documentfoundation.org/libreoffice/old/26.2.4.2/src/)
and [LibreOffice source at the exact build revision](https://github.com/LibreOffice/core/tree/0229ac93fcf0d7cbc6376066c6f35021cef002dc)
identify the corresponding upstream source.

## Publishing

A maintainer can run **Mirror LibreOffice** on `main` using GitHub Actions.
It takes no inputs and downloads from the original archive. Every file must pass
both checks before a draft is created. The workflow then verifies GitHub's
uploaded sizes and digests before publishing. It never replaces a release.
A rerun stops if the tag already has a release or draft. After a failed upload,
inspect and discard only the failed, unpublished draft before retrying.

For a local check on Linux, put the four original files under their exact names
in an empty directory and run `bash verify.sh /path/to/directory`. A successful
check prints the expected GitHub asset inventory. It does not run any installer.
