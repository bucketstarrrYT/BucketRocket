# BucketRocket

BucketRocket is an independent Minecraft launcher based on the PolyMC codebase. This fork focuses on a cleaner, easier-to-use home screen while preserving the underlying instance, version, mod-loader and modpack workflows.

> BucketRocket is not affiliated with, endorsed by, or sponsored by PolyMC, MultiMC, Mojang or Microsoft.

## Current development status

This branch contains the first BucketRocket branding and home-screen redesign. It is still a development build; a successful compile, automated tests and a runtime smoke test are required before publishing it as a stable installer.

### Included in this branch

- BucketRocket application branding and original bucket-and-rocket icon.
- Dark indigo/purple interface styling with a small animated home banner.
- A working **Create instance** shortcut in the banner, connected to the existing launcher action.
- Existing instance management, account controls, mod-loader and modpack workflows from the upstream launcher.
- Windows setup installer with a directory-selection page.
- A separate instance-storage folder that can be changed in **Settings → Launcher → Folders → Instances**. Pick a directory on C:, D: or another mounted drive.
- Local offline profiles for supported offline/local testing. Offline profiles do not grant Minecraft ownership, bypass Microsoft authentication or guarantee access to online-mode servers.

## Windows installation location

The Windows setup program asks where to install BucketRocket. You can choose a folder such as `D:\Games\BucketRocket` instead of the default under your user profile. This is the program installation folder.

Minecraft data is separate: open **Settings → Launcher → Folders → Instances** and choose the directory where instance folders should live. This allows the launcher itself and the Minecraft instances to be stored on different drives.

## Windows uninstall

BucketRocket is registered in Windows Apps and also adds an **Uninstall BucketRocket** Start Menu shortcut. The uninstaller removes the dedicated program folder selected during setup, its shortcuts and registry entries. It does not recursively erase the drive or the parent AppData directory.

The uninstall screen separately offers removal of the app-specific `%APPDATA%\\BucketRocket` data folder. This includes settings, accounts, cache and the default instances folder, so choosing it can delete local worlds and modpacks. The checkbox is selected by default but can be unchecked to keep that data. Custom instance, mod or icon directories stored outside the BucketRocket data folder (such as a folder you selected on D:) are left alone. Reparse points such as junctions and symbolic links are skipped during cleanup.

Setup refuses drive roots, reparse-point install paths and non-empty folders that are not already marked as a BucketRocket installation.

## Windows uninstall

BucketRocket is registered in Windows Apps and also adds an **Uninstall BucketRocket** Start Menu shortcut. The uninstaller removes the dedicated program folder selected during setup, its shortcuts and registry entries. It does not recursively erase the drive or the parent AppData directory.

The uninstall screen separately offers removal of the app-specific `%APPDATA%\BucketRocket` data folder. This includes settings, accounts, cache and the default instances folder, so choosing it can delete local worlds and modpacks. The checkbox is selected by default but can be unchecked to keep that data. Custom instance, mod or icon directories stored outside the BucketRocket data folder (such as a folder you selected on D:) are left alone. Reparse points such as junctions and symbolic links are skipped during cleanup.

Setup refuses drive roots, reparse-point install paths and non-empty folders that are not already marked as a BucketRocket installation.

## Microsoft account sign-in

BucketRocket does not reuse PolyMC's Microsoft application ID. Microsoft sign-in is enabled only when the build is configured with a client ID from a Microsoft app registration owned by the BucketRocket publisher.

Set the environment variable `BUCKETROCKET_MSA_CLIENT_ID` before running CMake. The client ID is a public application identifier, not a password. Follow Microsoft's current platform and redirect-URI requirements for a desktop application. Until a valid ID is configured, Microsoft premium sign-in is not ready in that build.

## Building

BucketRocket uses the upstream CMake and Qt 6 build system. Start with the upstream [build instructions](https://polymc.org/wiki/development/build-instructions/) for compiler, Qt and dependency setup.

For a local build, set `BUCKETROCKET_MSA_CLIENT_ID` in the build environment before configuring CMake. The repository's GitHub Actions workflows build Windows, Linux and macOS packages and run the CTest suite. For Microsoft sign-in in CI, set the repository Actions variable `BUCKETROCKET_MSA_CLIENT_ID` under Settings → Secrets and variables → Actions → Variables.

## Security and releases

Only use release files published from this repository. Release packages should be accompanied by SHA-256 checksums so downloaded files can be verified.

No project can promise that every Windows Defender, SmartScreen or third-party antivirus configuration will never show a warning. Publisher reputation, signing certificates and each user's security settings affect those warnings. BucketRocket is not digitally signed yet.

## External services

The inherited Imgur upload ID, CurseForge key proxy, PolyMC news feed, community links and Microsoft client ID are not reused by BucketRocket. Those integrations remain disabled until BucketRocket has its own app registrations, service endpoints and API credentials.

## License and attribution

The launcher code is distributed under **GPL-3.0-only**. Distributed binaries must be accompanied by the corresponding source and required license notices. Original PolyMC and MultiMC contributors retain their respective copyrights; BucketRocket is a fork and must preserve applicable upstream notices. See [LICENSE](LICENSE) and the [PolyMC source repository](https://github.com/PolyMC/PolyMC).
