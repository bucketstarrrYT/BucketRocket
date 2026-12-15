<!-- BucketRocket project home -->
<p align="center">
  <img src="program_info/bucketrocket-logo.png" alt="BucketRocket logo" width="148" />
</p>

<h1 align="center">BucketRocket</h1>
<p align="center">
  <strong>A clean cockpit for every Minecraft instance.</strong><br />
  Keep versions, modded setups, profiles and game data organized in one launcher.
</p>

<p align="center">
  <a href="https://github.com/bucketstarrrYT/BucketRocket/releases/latest">
    <img alt="Latest stable release" src="https://img.shields.io/github/v/release/bucketstarrrYT/BucketRocket?style=for-the-badge&label=STABLE" />
  </a>
  <a href="https://github.com/bucketstarrrYT/BucketRocket/releases">
    <img alt="Latest preview release" src="https://img.shields.io/github/v/release/bucketstarrrYT/BucketRocket?include_prereleases&style=for-the-badge&label=PRE-RELEASE" />
  </a>
  <a href="LICENSE">
    <img alt="GPL-3.0 license" src="https://img.shields.io/github/license/bucketstarrrYT/BucketRocket?style=for-the-badge" />
  </a>
</p>

<p align="center">
  <a href="https://github.com/bucketstarrrYT/BucketRocket/releases/latest"><strong>Get stable</strong></a>
  &nbsp;·&nbsp;
  <a href="https://github.com/bucketstarrrYT/BucketRocket/releases"><strong>Preview builds</strong></a>
  &nbsp;·&nbsp;
  <a href="https://github.com/bucketstarrrYT/BucketRocket/issues/new/choose"><strong>Report a problem</strong></a>
  &nbsp;·&nbsp;
  <a href="https://github.com/bucketstarrrYT/BucketRocket/actions"><strong>Build status</strong></a>
</p>

---

## Download BucketRocket

**All public downloads are in GitHub Releases.** Stable is for everyday use; pre-release is for testing upcoming builds.

| Channel | Download |
| --- | --- |
| **Stable** | [Latest stable release](https://github.com/bucketstarrrYT/BucketRocket/releases/latest) |
| **Pre-release** | [All preview builds](https://github.com/bucketstarrrYT/BucketRocket/releases) |

### Find the right file

- **Windows 10/11, Intel or AMD 64-bit:** choose the file starting with `01-BucketRocket-Windows-x64-Installer` and ending in `.exe`.
- **Windows ARM64:** choose `03-BucketRocket-Windows-ARM64-Installer` ending in `.exe`.
- **macOS (Intel + Apple Silicon):** choose `05-BucketRocket-macOS-Universal` ending in `.zip`.
- **Linux Intel/AMD 64-bit:** choose `06-BucketRocket-Linux-x86_64` ending in `.AppImage`.
- **Linux ARM64:** choose `07-BucketRocket-Linux-ARM64` ending in `.AppImage`.

Prefer not to install on Windows? Choose the matching **Portable** ZIP (files starting with `02-` for x64 or `04-` for ARM64). Linux files starting with `08-` or `09-` are updater metadata, not installers; most people should ignore them. The `10-` file contains SHA-256 checksums. The `11-` source archive includes submodules for GPL source distribution.

Temporary GitHub Actions artifacts are development outputs, not official public downloads.

### Platform package overview

| Platform | Main download | Optional |
| --- | --- | --- |
| 🪟 Windows x64 (Intel / AMD) | Setup `.exe` | Portable `.zip` |
| 🪟 Windows ARM64 | Setup `.exe` | Portable `.zip` |
| 🍎 macOS Universal (Intel + Apple silicon) | Universal `.zip` | — |
| 🐧 Linux x86_64 | AppImage | Updater metadata |
| 🐧 Linux ARM64 | AppImage | Updater metadata |

## What is BucketRocket?

BucketRocket is an independent Minecraft launcher based on the PolyMC codebase. It keeps the familiar power-user instance workflow while giving it a distinct BucketRocket identity and a redesigned home screen.

- **Organized instances:** keep different Minecraft versions, modded profiles and configurations separate.
- **Version and mod-loader workflows:** manage supported Minecraft versions and mod-loader installations from the launcher.
- **Modpack workflows:** create and manage instances using supported modpack sources.
- **Custom storage:** choose where your instances live, including another drive such as D:\Games\Minecraft Instances.
- **Local profiles:** use supported offline/local profiles for local testing. They do not provide Minecraft ownership or bypass online-server authentication.
- **BucketRocket interface:** dark indigo styling, a custom launcher identity and a quick path to creating an instance.
- **Axolotl ambience:** four original illustrated backdrops are rotated randomly at startup on a deep indigo background.
- **Discover cards:** mod projects show their creator and provider alongside the icon, title and description.
- **Quick access:** the home dashboard has shortcuts for creating instances, managing accounts and opening preferences.

## Windows setup

1. Open the [Releases page](https://github.com/bucketstarrrYT/BucketRocket/releases) and download the Windows installer for your architecture.
2. Run the Windows x64 installer on a standard 64-bit Windows PC.
3. Choose the program installation folder in the setup wizard. For example, D:\Apps\BucketRocket.
4. Open **Settings → Launcher → Folders → Instances** to choose a separate location for Minecraft instances, such as D:\Games\Minecraft Instances.

The program folder and the Minecraft instance/data folder are separate settings. Moving the launcher does not automatically move existing instances.

## Uninstalling and protecting your data

The Windows uninstaller removes the dedicated BucketRocket program folder, shortcuts and its uninstall registration. It separately offers to remove BucketRocket's app-specific data folder.

That data folder can contain launcher settings, accounts, cache and locally stored instances. **Removing it can delete worlds and modpacks.** Read the uninstaller prompt carefully and leave the data-cleanup option disabled when you want to keep your Minecraft data. Custom instance, mod or icon folders outside the BucketRocket data directory are not intended to be removed by the app-data cleanup.

## Accounts and sign-in

Microsoft sign-in requires a Microsoft application registration owned/configured by the BucketRocket publisher. A build without the publisher's BUCKETROCKET_MSA_CLIENT_ID cannot offer working Microsoft premium sign-in. The project does not reuse PolyMC's Microsoft application ID.

Offline/local profiles are only for supported local use. They do not grant ownership of Minecraft, bypass Microsoft authentication, or guarantee access to online-mode servers.

## Building from source

BucketRocket uses CMake and Qt 6. Start with the upstream [build instructions](https://polymc.org/wiki/development/build-instructions/) for toolchain and dependency setup.

Clone the repository with its submodules:

    git clone --recursive https://github.com/bucketstarrrYT/BucketRocket.git
    cd BucketRocket

For builds that need Microsoft sign-in, configure BUCKETROCKET_MSA_CLIENT_ID using the publisher's own Microsoft app registration. In GitHub Actions, configure it under **Settings → Secrets and variables → Actions → Variables**.

The repository's Actions workflows build Windows, Linux and macOS packages and run the CTest suite. Check the [Actions page](https://github.com/bucketstarrrYT/BucketRocket/actions) for CI results.

## Project identity, license and attribution

BucketRocket is an independent community project. It is **not affiliated with, endorsed by, or sponsored by** PolyMC, MultiMC, Mojang or Microsoft. Minecraft is a trademark of Microsoft/Mojang; all related rights remain with their owners.

The launcher code is distributed under **GPL-3.0-only**. Distributed binaries must be accompanied by the corresponding source and required license notices. Original PolyMC and MultiMC contributors retain their respective copyrights. See [LICENSE](LICENSE) and the [PolyMC source repository](https://github.com/PolyMC/PolyMC).
