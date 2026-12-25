# Install and verify Lore

This guide explains how to install and independently verify Lore on **Linux**, **macOS**, and **Windows**, with their current signing status.

---

## Important Distinction: Supply-Chain Trust vs. OS Code Signing

Every release includes:
- **SHA-256 Checksums** (`checksums.txt` and `binaries.sha256`)
- **CycloneDX 1.5 SBOM** (`lore_<version>_sbom.cdx.json`)
- **Build Provenance** (`BUILD-PROVENANCE.txt`)

> **What these do and do not show:**
> Checksums show that a file is the one Lore released, and the SBOM lists what is in it. They are **not** a substitute for **Windows Authenticode code signing** (SmartScreen / WDAC) or **Apple Developer ID signing + notarization** (macOS Gatekeeper).

---

## 1. Linux (x64 & ARM64)

### Inspectable Install (Recommended for Security-Conscious Users)
```bash
VERSION="0.11.0-rc.6"
ARCH="$(uname -m | sed 's/x86_64/amd64/;s/aarch64/arm64/')"
BASE="https://github.com/fayzkk889/lore/releases/download/v${VERSION}"

curl -fsSLO "${BASE}/lore_${VERSION}_linux_${ARCH}.tar.gz"
curl -fsSLO "${BASE}/checksums.txt"
grep "lore_${VERSION}_linux_${ARCH}.tar.gz" checksums.txt | sha256sum -c -

tar -xzf "lore_${VERSION}_linux_${ARCH}.tar.gz"
./lore --version
mkdir -p ~/.local/bin && install -m 0755 ./lore ~/.local/bin/lore
~/.local/bin/lore setup
```

### Convenience Install
```bash
curl -fsSL https://loredev.co/install.sh | bash
```

---

## 2. macOS (Apple Silicon ARM64 & Intel x64)

### Signing and notarization
macOS release binaries are **NOT signed with an Apple Developer ID certificate and are NOT Apple-notarized**:

| Signing Type | What It Does | Satisfies Gatekeeper for Downloaded Files? |
|---|---|---|
| **Ad-hoc signing** (`codesign --sign -`, or Go's default `darwin/arm64` linker signature) | Satisfies Apple Silicon's mandatory Mach-O signature requirement so local/unquarantined ARM64 binaries can execute. | **No.** Browser-downloaded or quarantined files still trigger Gatekeeper. |
| **Apple Developer ID + Notarization** | Cryptographically binds the binary to an Apple-verified developer identity and Apple malware scan. | **Yes.** |

> **Never disable macOS Gatekeeper system-wide** (never run `spctl --master-disable`).

### Option A: Installer (Recommended)
```bash
curl -fsSL https://loredev.co/install.sh | bash
```
The installer checks the archive's SHA-256 and runs the program once before installing it. Files downloaded with `curl` do not get the browser quarantine flag, so Gatekeeper does not normally check them. That is not a substitute for notarization.

### Option B: Homebrew
```bash
brew install fayzkk889/tap/lore
lore setup
```
To upgrade, run `brew upgrade lore`, then `lore setup` again. Your agents run the copy that setup puts in `~/.lore/bin`.
Since Homebrew 6, installing by this full name trusts only this formula, not the whole tap. Homebrew checks the archive's SHA-256. The program inside is still not Apple-notarized.

### Option C: Inspectable GitHub Release Tarball
```bash
VERSION="0.11.0-rc.6"
ARCH="$(uname -m | sed 's/x86_64/amd64/')"
BASE="https://github.com/fayzkk889/lore/releases/download/v${VERSION}"

curl -fsSLO "${BASE}/lore_${VERSION}_darwin_${ARCH}.tar.gz"
curl -fsSLO "${BASE}/checksums.txt"
grep "lore_${VERSION}_darwin_${ARCH}.tar.gz" checksums.txt | shasum -a 256 -c -

tar -xzf "lore_${VERSION}_darwin_${ARCH}.tar.gz"
./lore --version
./lore setup
```
If macOS quarantined a browser-downloaded archive, review the verified SHA-256 first, then allow the single binary through **System Settings → Privacy & Security → Open Anyway** (never disable Gatekeeper globally).

---

## 3. Windows (x64 & ARM64)

### Signing
The Windows downloads on GitHub are not code signed:
- Windows SmartScreen may show an "Unknown publisher" warning on unsigned executables.
- **Smart App Control** blocks unsigned programs that Microsoft does not recognise yet. [Microsoft offers no exception for a single app](https://support.microsoft.com/en-us/windows/security/threat-malware-protection/smart-app-control-frequently-asked-questions), so on those PCs Lore needs a signed build.
- Managed devices enforcing **Windows Application Control (WDAC)** block unsigned executables by policy.
- **Never disable SmartScreen, Defender, or WDAC.** Verify the SHA-256 digest before running. If your organization requires signed programs, wait for a signed release.

### Inspectable Install (PowerShell)
```powershell
$Version = "0.11.0-rc.6"
$Arch = if ($env:PROCESSOR_ARCHITECTURE -eq "ARM64") { "arm64" } else { "amd64" }
$Base = "https://github.com/fayzkk889/lore/releases/download/v$Version"
$Zip = "lore_${Version}_windows_${Arch}.zip"

Invoke-WebRequest "$Base/$Zip" -OutFile $Zip
Invoke-WebRequest "$Base/checksums.txt" -OutFile checksums.txt

$Expected = ((Get-Content checksums.txt | Select-String $Zip).Line -split "\s+")[0].ToLower()
$Actual = (Get-FileHash -Algorithm SHA256 $Zip).Hash.ToLower()
if ($Actual -ne $Expected) { throw "SHA-256 mismatch!" }
Write-Host "SHA-256 verified: $Actual"

Expand-Archive $Zip -DestinationPath "$env:LOCALAPPDATA\lore" -Force
& "$env:LOCALAPPDATA\lore\lore.exe" --version
& "$env:LOCALAPPDATA\lore\lore.exe" setup
```

### Convenience Install (PowerShell)
```powershell
irm https://loredev.co/install.ps1 | iex
```
---

## 4. Optional Local Hybrid Semantic Search ($0, 100% Loopback)

Lore runs 100% offline with zero external inference by default. If you already have Ollama running locally with an embedding model (e.g., `ollama pull all-minilm`), you can opt into local loopback hybrid semantic search at any time:

```bash
lore setup --semantic
```
Lore only talks to `127.0.0.1:11434` and never transmits data off-device.
