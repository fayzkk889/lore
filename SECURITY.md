# Security policy

Please do not open a public issue for a vulnerability that could expose local
conversations, source code, credentials, files, or model-provider API keys.

## Fixed in 0.11.0-rc.4

Both problems affect 0.11.0-rc.2 and older versions with the same features. Upgrade to 0.11.0-rc.5, which contains both fixes.

- **Project isolation.** When the current project had no match, or a question named a ticket ID, recall searched every project. The automatic prompt hook did this too, so text from one project could reach the AI provider used in another.
- **LoRe Studio.** While `lore ui` was running, a website you visited could read your memories through DNS rebinding.

## Reporting

Report it privately to the maintainer:

- GitHub: https://github.com/fayzkk889
- X: https://x.com/tana_shahh

Include the Lore version, operating system, clear reproduction steps, and the
kind of data that could be affected.
