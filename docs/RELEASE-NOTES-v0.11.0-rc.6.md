# Lore v0.11.0-rc.6 — Release Notes

A small corrective release. It fixes how `lore setup`, `connect` and `disconnect`
change the settings of your coding agents, and a few wrong status messages.
How Lore stores and recalls memory has not changed.
**If you use Codex with an older version, please upgrade.**

## Fixed

- **Codex and the ChatGPT app could stop starting after setup.** When a comment
  stood straight above Lore's block in Codex's `config.toml`, often a leftover
  `# END LORE MEMORY`, setup joined that line to the next server's header. The file was still valid TOML,
  but Codex refused it. Lore now replaces only its own lines, and compares the result
  with the original before it saves.
- **Files damaged at a leftover `# END LORE MEMORY` line are repaired** by running `lore setup` (or
  `lore disconnect codex`) with this version. A backup is made first.
  If the joined line is a comment of your own, put the line break back by hand.
- **Servers added later with `codex mcp add` were deleted.** Codex writes them inside
  Lore's block, and the next setup removed them. They are now kept.
- **Security wrappers are kept.** If you run Lore behind a tool such as MCPSense guard,
  setup used to replace that entry with a direct one. Now it leaves the entry as it is,
  in every supported agent, and tells you how to move it to a new copy of Lore if needed.
- **A failed setup could delete an agent's settings file.** This happened when Lore was
  already connected and the markers in the agent's instructions file were damaged.
- **Your own options in Lore's entry are kept**: environment variables, timeouts, trust and
  tool approvals, and a memory location you chose. Setup and connect change only the command.
  An entry you turned off stays off. Before, all of these were reset.
- **Codex settings written in another TOML style** could be changed into a file Codex refuses.
  Lore now handles the style, or leaves the file as it is and prints what to add by hand.
- **Nothing is saved until the whole change is checked.** Lore compares the new settings with
  the old ones first. If a step fails, every file is put back. If another program saves the
  file at the same moment, Lore starts again from the new content.
- Read-only settings files are respected. Lore stops and says so.
- Settings files with a byte order mark work. Gemini CLI cannot read such files itself, so for
  Gemini CLI Lore stops and tells you to save the file without it.
- Line endings, links and, on Windows, a file's access rules are kept.
- `lore disconnect --all` in the Microsoft Store version always ended with an error, even when
  Roo Code and Claude Desktop were not installed. Now it does so only when Lore is still in
  their settings and you have to remove it by hand.
- `lore status` and Studio showed 0 saved memories. They now count what you saved with
  "remember" or in Studio.
- An agent whose settings start a Lore program that no longer exists is no longer shown as
  connected. `lore status`, `lore adapters`, `lore doctor` and Studio say what is wrong.

## Backups of your settings

Lore keeps the last two versions of each settings file it changes, beside the file:
`.lore-backup-latest` and `.lore-backup-previous`. Earlier versions made a new backup every time
and never removed any. Lore does not delete those older `.lore-backup-*` files either.
`lore disconnect` tells you how many there are for the agents you disconnect. **Backups can hold keys and tokens from
your settings.** Delete them when you no longer need them, and do not share them.

If a server disappeared from your Codex settings after an earlier setup, look in the
`config.toml.lore-backup-*` files beside `config.toml`.

## Tested with

- Real programs loaded the settings that this version wrote: Codex 0.180.0-alpha.5.1 and
  0.167.0-alpha.3.2 (the two that come with the ChatGPT app for Windows), Claude Code, Gemini CLI,
  Qwen Code, OpenCode and Antigravity. This shows that they accept the settings. It is not a test of an
  agent answering from memory. The [0.11.0-rc.5 notes](RELEASE-NOTES-v0.11.0-rc.5.md) list those tests.
- Windsurf, Cursor, Cline, Roo Code, Continue and Claude Desktop were tested with settings files
  only, not with the programs.
- LoRe itself, without real agents, ran natively on GitHub machines: Windows x86-64 and ARM64,
  macOS on Intel and Apple Silicon, and Linux ARM64. The exact release files passed install, upgrade
  from 0.11.0-rc.5, project separation, forgetting and Studio access checks with sample chats.
  On Linux x86-64 the same files passed in WSL.
- No agent was asked to answer from memory with this version. How Lore stores and recalls memory has
  not changed since the versions listed in the 0.11.0-rc.5 notes.

## Known limitations

- Settings files that contain comments in JSON are not changed. Lore prints what to add by hand.
- JSON settings are written with standard indentation. Their content stays the same.
- If you wrote your own entry for Lore in Codex or Continue, Lore does not change it and tells
  you which command to use.
- Setup reconnects an agent that you disconnected earlier.
- If settings for Lore stand outside its block in `config.toml`, disconnect stops and
  asks you to remove them, because Codex would not start with only those left.
- The other limitations in the [0.11.0-rc.5 notes](RELEASE-NOTES-v0.11.0-rc.5.md) still apply.

## Upgrade and rollback

Close your agents, install, run `lore setup`, and restart the agents. The archive format
has not changed. Going back to 0.11.0-rc.5 brings these problems back.
