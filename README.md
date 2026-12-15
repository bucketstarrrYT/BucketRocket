# BucketRocket

BucketRocket is an independent, community-built Minecraft launcher based on the PolyMC codebase. It aims to provide a simpler, cleaner launcher experience with support for separate game instances, mod loaders, modpacks, and user-selected storage locations.

> BucketRocket is not affiliated with, endorsed by, or sponsored by PolyMC, MultiMC, Mojang, or Microsoft.

## Project status

BucketRocket is currently in development. Windows builds and features are not considered production-ready until the automated build and runtime tests pass. Do not install unofficial binaries from third-party sources.

## Planned features

- A refreshed, easier-to-use interface and BucketRocket branding.
- Microsoft account sign-in for users who own Minecraft: Java Edition.
- Local offline profiles for supported offline/local testing scenarios. Offline profiles do not grant ownership, bypass Microsoft authentication, or guarantee access to online-mode servers.
- Separate launcher data and Minecraft instance directories, including user-selected drives such as C: or D:.
- Minecraft versions, mod loaders, and modpack instances supported by the underlying launcher.
- Transparent release builds with checksums and source code.

## Building

BucketRocket is based on PolyMC and follows its CMake/Qt 6 build system. See the upstream build documentation for required tools and dependencies: https://polymc.org/wiki/development/build-instructions/.

## Security

Only install releases published in this repository. Release packages should include SHA-256 checksums. No software can promise that every antivirus or SmartScreen configuration will never show a warning; signing and reputation depend on the final release process.

## License and attribution

The launcher code is distributed under GPL-3.0-only. This project must preserve the applicable license notices and provide corresponding source for distributed binaries. Original PolyMC and MultiMC contributors retain their respective copyrights. See [LICENSE](LICENSE) and the upstream project at https://github.com/PolyMC/PolyMC.
