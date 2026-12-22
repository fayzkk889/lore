# Code signing

Lore's Windows programs are not code signed, and its macOS programs are not
signed with an Apple Developer ID or notarized. Every release includes SHA-256
checksums, a CycloneDX SBOM and build details. The installers check the
SHA-256 before they install anything.

Checksums show that a file is the one we released. They do not replace code
signing. Keep SmartScreen, Smart App Control and Gatekeeper on.
