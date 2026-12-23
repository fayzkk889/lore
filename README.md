# LoRe

**Different agents. Same memory.**

LoRe gives your coding agents one shared memory, kept on your computer. It reads the sessions your agents already save, keeps them in one local archive, and hands the original messages back to whichever agent asks.

Recall stays in the project you are in. To look in another project, name it or ask to search all projects.

No account, no API key and no telemetry.

> **Using 0.11.0-rc.2 or older? Please upgrade to 0.11.0-rc.4.** Older versions could recall text from other projects, and a website could read LoRe Studio while it was open. Your memories are kept. [Details](docs/RELEASE-NOTES-v0.11.0-rc.4.md)

## Install

Linux and macOS:

```sh
curl -fsSL https://raw.githubusercontent.com/fayzkk889/lore/main/install.sh | bash
```

With Homebrew:

```sh
brew install fayzkk889/tap/lore
lore setup
```

Windows, in PowerShell:

```powershell
irm https://raw.githubusercontent.com/fayzkk889/lore/main/install.ps1 | iex
```

The quick installer checks the download's SHA-256, then runs `lore setup`, which connects your agents and imports their history. Restart your agents, open a project and ask one to continue where you left off.

[Step by step install](https://loredev.co/install) · [Docs](https://loredev.co/docs) · [Benchmarks](https://loredev.co/benchmarks) · [Releases](https://github.com/fayzkk889/lore/releases)

## Which agents work

Connecting an agent and syncing its chats are separate. A connected agent can recall and save memories. Only some agents' own chats are added automatically.

| Agent | Recall tested with the real agent | Its own chats sync |
|---|---|---|
| Claude Code, Codex, Qwen Code, Gemini CLI | Yes, on Linux | Yes |
| Cline, in the terminal and in VS Code | Yes, on Linux | Yes |
| Continue, in the terminal | Yes, on Linux | Yes |
| Continue, in VS Code | Yes, on Linux | Not in the right project yet, see the [release notes](docs/RELEASE-NOTES-v0.11.0-rc.4.md) |
| OpenCode | Yes, on Linux | No |
| Cursor CLI | Connects and lists LoRe's tools. Recall needs an account, not tested | No |
| Antigravity CLI | Lists LoRe as a server. Recall needs an account, not tested | No |
| Windsurf, Roo Code, Claude Desktop | Not tested with this version | No |
| Aider | Not supported, it has no MCP support | No |

## Which systems were tested

| System | 0.11.0-rc.4 |
|---|---|
| Linux x86-64 | Tested, including install and upgrade |
| Windows x86-64 | Built, not run for this version |
| macOS, Linux ARM64, Windows ARM64 | Built, not run |

## Everyday commands

| Command | What it does |
|---|---|
| `lore setup` | Connect your agents and import their history. Safe to run again. |
| `lore ui` | Open LoRe Studio, a local page to search, save and forget. |
| `lore recall "<question>"` | Search your history from the terminal. |
| `lore remember "<fact>"` | Save one fact or decision. |
| `lore doctor --fix` | Check the archive and repair the index. |

## Good to know

- Windows builds are not code signed and macOS builds are not notarized by Apple. Your system may warn you, and Windows Smart App Control may block LoRe. Keep those protections on. See [verification](docs/DISTRIBUTION-AND-VERIFICATION.md).
- LoRe does not find or remove passwords and keys in your chats, and the archive is not encrypted.
- Web chats on claude.ai and chatgpt.com are not synced. You can [import an export](https://loredev.co/docs#import).
- Your agent sends recalled messages to its own model provider as part of its prompt. See [privacy](PRIVACY.md).
- LoRe is free to use and closed source, under the [Free Binary License](LICENSE). Older MIT-licensed versions keep their original terms.

Found a problem? [Open an issue](https://github.com/fayzkk889/lore/issues) without private chats or credentials.
