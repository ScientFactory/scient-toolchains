# Scient toolchains

This repository mirrors unmodified third-party installers for Scient development
and continuous integration. For the Scient app itself, see
[Scient Desktop](https://github.com/ScientFactory/scient-desktop).

## LibreOffice 26.8.4

The [pinned inventory](https://github.com/ScientFactory/scient-toolchains/blob/main/libreoffice-26.8.4.txt)
records the SHA-256, byte size and original URL of each installer, as published by
The Document Foundation (TDF). To check a pin, add `.mirrorlist` to its URL.
The [releases page](https://github.com/ScientFactory/scient-toolchains/releases)
lists available mirrors. Verify every download against the original pins.

This is an independent mirror. LibreOffice is a project of The Document Foundation,
released under the [Mozilla Public License 2.0](https://www.mozilla.org/MPL/2.0/).
The original [license terms](https://www.libreoffice.org/licenses/), including those
for bundled third-party components, and accompanying notices apply.

### Corresponding source

LibreOffice 26.8.4 is build 26.8.4.1. TDF publishes its
[source archives](https://download.documentfoundation.org/libreoffice/src/26.8.4/)
([long-term copy](https://downloadarchive.documentfoundation.org/libreoffice/old/26.8.4.1/src/)).

| Installers | Source revision |
| --- | --- |
| Windows, Linux | [`libreoffice-26.8.4.1`](https://github.com/LibreOffice/core/tree/5c56e20be6e87f32decd2f2b2a1193561a2fb49b) |
| macOS, both architectures | [`libreoffice-26.8.4.1-macfix1`](https://github.com/LibreOffice/core/tree/45ac747bff3b97c2a418fdd292fa62e321db726b) |

TDF rebuilt the macOS installers with a
[Java version check fix](https://github.com/LibreOffice/core/commit/05ef1578ff24e4c850d4e915738ceecd53b613aa)
that is not in the source archives. The dictionaries, help and translations are
submodules of each revision and have the same content in both.

## Publishing

A maintainer can run **Mirror LibreOffice** on `main` using GitHub Actions.
It takes no inputs and downloads from the official TDF host, which redirects to
its mirrors. That host keeps only recent versions, so publish soon after an upgrade.
Every file must pass both checks before a draft is created. The workflow then
verifies GitHub's uploaded sizes and digests before publishing. It never replaces
a release.
A rerun stops if the tag already has a release or draft. After a failed upload,
inspect and discard only the failed, unpublished draft before retrying.

For a local check on Linux, put the four original files under their exact names
in an empty directory and run `bash verify.sh /path/to/directory`. A successful
check prints the expected GitHub asset inventory. It does not run any installer.

## Support deadline

TDF plans to end support for LibreOffice 26.8 on
[13 June 2027](https://wiki.documentfoundation.org/ReleasePlan/26.8#End_of_Life).
**LibreOffice support deadline** checks that date twice a month and can be run by
hand. From 120 days before the deadline (13 February 2027) the run fails on purpose,
so GitHub notifies the person who last changed its schedule. It never publishes.

GitHub disables schedules in public repositories after 60 days without activity.
If that happens, enable the workflow again from the Actions tab.

When upgrading the mirror to another release line, update the date in
`.github/workflows/support.yml` from TDF's release plan.
