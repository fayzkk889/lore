# Lore v0.11.0-rc.4 — Release Notes

This release fixes the problems found in the acceptance test of 0.11.0-rc.2 and
0.11.0-rc.3. Upgrading is recommended for everyone.

## Behaviour that changed

- **Recall stays in the current project.** Earlier versions searched every project
  when the current one had no match, and always when a question named a ticket ID.
  The automatic prompt hook did this too, so text from one project could be sent to
  the AI provider used in another. Now only the current folder is searched. Name a
  project, or use `all_projects` / `--all-projects`, to look elsewhere. `lore recall`
  in the terminal follows the same rule; it used to search everything.
- **Several folders with the same name are no longer mixed.** Lore lists them and
  asks for a `workspace_id`.
- **Unknown project.** If Lore cannot tell which project a client is in, it searches
  only records saved without a project.
- **`lore status`, `lore doctor` and `lore setup` now fail (exit code 1)** when the
  archive exists but cannot be read. Setup also fails when a client could not be
  connected. Before, status said "not initialized yet".

Your archive needs no conversion. Nothing is deleted or moved, except that Gemini
CLI and Cline chats filed under no project move to their real one at the next sync.

## Fixed

- **Lore Studio** could be read by a website you visited while Studio was open,
  through DNS rebinding. Studio now answers only requests that carry a key made for
  that run, sent to its exact address from its own page.
- **Same-day order.** Recalled messages show the time to the second, so an agent can
  tell which of two decisions from one day is newer.
- **Prompt hook.** It stayed silent for many ordinary prompts, especially tasks and
  two-part questions. In our test set it now helps with 24 of 26 (19 before), and
  still adds something unneeded to 2 of 24 others.
- **Long keyword queries** could return nothing after one more word was added.
- **Continue** is connected in `~/.continue/config.yaml`, which its command line
  reads. **OpenCode** and **Antigravity** use the settings they really read. **Roo
  Code** uses its documented settings file. **Gemini CLI** and **Cline** chats are matched to
  their project.
- **Setup** starts the Lore server and reads settings back before it reports a
  client. Repeating it changes nothing and creates no extra backups.
- **Privacy text** no longer suggests that Lore filters secrets. It does not.

## Tested with

Real agents on Linux x86-64 (WSL), in clean test profiles, with a small local model.
The Linux binary is the one in this release.

| Agent | Recall by the agent | Its own chats sync |
|---|---|---|
| Claude Code 2.1.351 | Yes | Yes |
| codex-cli 0.179.0 | Yes | Yes |
| Qwen Code 0.31.0 | Yes | Yes |
| Gemini CLI 0.74.1 (answers from a local model) | Yes | Yes |
| Cline CLI 3.0.77 | Yes | Yes |
| Continue CLI 1.5.47 | Yes | Yes |
| OpenCode 2.6.6 | Yes | No |
| Cline 4.1.30 in VS Code | Yes | Yes |
| Continue 2.0.0 in VS Code | Yes | Filed under a separate project, see below |
| Antigravity CLI 1.6.3 | Not tested, needs an account. It lists Lore as a server | No |
| Cursor CLI 2026.12.15 | Not tested, needs an account. It connects and lists all 21 tools | No |
| Aider 0.86.2 | No MCP support | No |

The Windows, macOS and ARM64 programs were built from the same source but were not
run for this release.

## Known limitations

- Lore does not detect or remove passwords and keys. The archive is not encrypted.
- OpenCode, Cursor, Windsurf, Antigravity, Roo Code and Claude Desktop can use Lore,
  but their own chats are not synced. Aider cannot connect because it has no MCP support.
- Chats from the Continue extension in VS Code are synced, but under a separate
  project with the same name, so recall in your folder does not show them. Lore may
  say that several folders have that name. The Continue command line is not affected.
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
restart the agents. To go back, install the older version and run its `lore setup`.
The archive format has not changed.
