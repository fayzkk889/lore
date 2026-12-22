# LoRe

**Different agents. Same memory.**

LoRe gives your coding agents one shared memory, kept on your computer. It reads the sessions that Claude Code, Codex and Qwen Code already save, keeps them in one local archive, and hands the original messages back to whichever agent asks. Any other agent that supports MCP can connect too.

No account, no API key and no telemetry.

## Install

Linux and macOS:

```sh
curl -fsSL https://loredev.co/install.sh | bash
```

Windows, in PowerShell:

```powershell
irm https://loredev.co/install.ps1 | iex
```

The installer checks the download's SHA-256, then runs `lore setup`, which connects your agents and imports their history. Restart your agents, open a project and ask one to continue where you left off.

[Step by step install](https://loredev.co/install) · [Docs](https://loredev.co/docs) · [Benchmarks](https://loredev.co/benchmarks) · [Releases](https://github.com/fayzkk889/lore/releases)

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
- Web chats on claude.ai and chatgpt.com are not synced. You can [import an export](https://loredev.co/docs#import).
- Your agent sends recalled messages to its own model provider as part of its prompt. See [privacy](PRIVACY.md).
- LoRe is free to use and closed source, under the [Free Binary License](LICENSE). Older MIT-licensed versions keep their original terms.

Found a problem? [Open an issue](https://github.com/fayzkk889/lore/issues) without private chats or credentials.
