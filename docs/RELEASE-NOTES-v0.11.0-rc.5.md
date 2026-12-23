# Lore v0.11.0-rc.5 — Release Notes

A small release. It fixes the known problem with the Continue extension in
0.11.0-rc.4 and changes nothing else in the program. It contains every security fix
from 0.11.0-rc.4. If you use 0.11.0-rc.2 or older, please upgrade: see the
[0.11.0-rc.4 notes](RELEASE-NOTES-v0.11.0-rc.4.md) for the two security problems.

## Fixed

- **Continue in VS Code.** The extension saves its folder as an address such as
  `file:///home/me/app`. Lore took that for a different folder, so those chats landed
  in a separate project with the same name. They now belong to the same project as
  the chats of your other agents in that folder. This covers spaces and other encoded
  characters, Windows drives and network shares.
- **Existing chats move by themselves** at the next sync, once. Chats you had
  forgotten stay forgotten. Records that `lore memory consolidate` made from a moved
  chat are removed; run the command again if you use it.
- An address Lore cannot read for certain keeps a project of its own. Lore does not
  guess, so two folders are never mixed.

## Tested with

Real agents on Linux x86-64 (WSL), in clean test profiles, with a small local model.

| Agent | Recall by the agent | Its own chats sync | Tested on |
|---|---|---|---|
| Continue 2.0.0 in VS Code | Yes | Yes | rc.5 |
| codex-cli 0.179.0 | Yes | Yes | rc.5 |
| Claude Code 2.1.351 | Yes | Yes | rc.4 |
| Qwen Code 0.31.0 | Yes | Yes | rc.4 |
| Gemini CLI 0.74.1 (answers from a local model) | Yes | Yes | rc.4 |
| Cline CLI 3.0.77, and Cline 4.1.30 in VS Code | Yes | Yes | rc.4 |
| Continue CLI 1.5.47 | Yes | Yes | rc.4 |
| OpenCode 2.6.6 | Yes | No | rc.4 |
| Antigravity CLI 1.6.3 | Not tested, needs an account. It lists Lore as a server | No | rc.4 |
| Cursor CLI 2026.12.15 | Not tested, needs an account. It connects and lists all 21 tools | No | rc.4 |
| Aider 0.86.2 | No MCP support | No | |

On rc.5, a decision typed only into Continue's chat in VS Code was found by Codex in
the same folder, and not from another folder. Agents marked rc.4 were not run again,
because the code they use did not change.

Lore itself, without real agents, also ran natively on GitHub machines: Windows x86-64
and ARM64, macOS on Intel and Apple Silicon, and Linux ARM64. The exact release files
passed install, upgrade from rc.4, project separation, forgetting and Studio access
checks with sample chats. Real agents have not been run with this version on those
systems, and neither has Windows with Smart App Control on.

## Known limitations

- Lore does not detect or remove passwords and keys. The archive is not encrypted.
- OpenCode, Cursor, Windsurf, Antigravity, Roo Code and Claude Desktop can use Lore,
  but their own chats are not synced. Aider cannot connect because it has no MCP support.
- Folders that an editor opens over a remote connection and saves with an address
  other than `file://` stay separate projects.
- Recall with Windsurf, Roo Code, Antigravity, Cursor and Claude Desktop has not been
  tested with this version.
- Agents decide for themselves when to call Lore and can misread what it returns.
  Small local models do so more often. Check the cited message for anything important.
- Records from older versions that have a project name but no folder appear in the
  folder with that name when only one such folder is known.
- While Studio is open, its key is visible to other users of the same computer who
  can list running programs.
- Windows builds are not code signed and macOS builds are not notarized. Keep Smart
  App Control and Gatekeeper on.

## Upgrade and rollback

Close your agents, back up `~/.lore/archive.json`, install, run `lore setup`, and
restart the agents. The archive format has not changed.

To go back to 0.11.0-rc.4, install it and run its `lore setup`. It reads Continue's
VS Code chats again under the separate project. **A Continue VS Code chat that you
forgot in 0.11.0-rc.5 comes back in 0.11.0-rc.4**, because the older version knows it
under another name. Forget it there again, or delete the chat in Continue first.
Going forward to 0.11.0-rc.5 again leaves one copy of each chat.
