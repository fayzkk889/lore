# Lore privacy policy

Effective: with Lore 0.11.0-rc.4 and later. Last changed December 24, 2026

Lore is local-first software. The Lore memory runtime does not require a Lore
account, does not contain telemetry, and does not send the local memory archive
to Lore or to a Lore-operated server.

## Data Lore reads

When connected, Lore may read local transcripts from supported AI clients stored
on the same computer: Codex, Claude Code, Qwen Code, Gemini CLI, the Cline CLI
and Continue, plus any client described by the user in
`~/.lore/adapters/`. It reads the visible user and assistant messages in them. It
does this at startup, about once a minute while a connected client is open, and
before recall. Lore does not read chats from OpenCode, Cursor, Windsurf, Antigravity,
Roo Code, Aider, Claude Desktop or ChatGPT by itself. It can read a file or export
when the user explicitly asks to import it.

To add itself, `lore setup` also reads and changes the settings files of the
clients it finds. It keeps the last two versions of each file it changed beside that
file (`.lore-backup-latest` and `.lore-backup-previous`). These backups stay on your
computer and can hold keys or tokens that were in the settings. Lore does not remove
them when you disconnect or uninstall. Versions before 0.11.0-rc.6 made a new backup
for every change; Lore leaves those files in place too.

Lore never bypasses client privacy controls or scrapes cloud-only chat histories
without explicit user export or authorized integration.

## Data Lore stores

Lore stores its normalized memory archive (`archive.json`), write-ahead delta log
(`archive.json.wal`), search index, optional local vector cache (`.vec-index`),
source manifest, and configuration under the user's local Lore directory,
normally `~/.lore`.

The user can inspect remembered items through Lore, update explicit memories,
export/compact archives (`lore memory compact` / `lore memory prepare-downgrade`),
and permanently forget cited conversations. Forgotten automatically discovered
conversations are recorded as tombstones and suppressed during later
synchronization unless the user explicitly restores them. Deleting or forgetting
records also prunes their hashes from the local `.vec-index` cache.

## Which project a memory can appear in

Recall stays inside the project you are in. This holds for every way of reading
memory: the MCP tools, the automatic prompt hook, `lore recall`, `lore memory`,
Lore Studio and the browser extension.

- A project is one exact folder. Agents share memory when they work in the same
  folder.
- Nothing found means nothing found. Lore does not look in other projects
  instead, and a ticket ID does not change that.
- To read another project, ask for it by name: `project` in the MCP tools,
  `--project` in the terminal, or the project list in Studio. If several folders
  have that name, Lore lists them and asks for a `workspace_id`.
- To search everything, use `all_projects` or `--all-projects`. The prompt hook
  cannot do either.
- If Lore cannot tell which project a client is in, it searches only records that
  were saved without a project, and says so.
- Records from older versions that have a project name but no folder are shown in
  the folder with that name, unless several folders share it.

Projects are separated to keep unrelated work apart. This is not access control:
any program running as the same user can read the archive file.

## Network activity and optional model assistance

Default Lore operation (import, WAL persistence, indexing, knowledge formation,
conflict/supersession analysis, search, context compilation, citation lookup,
update, and deletion) runs deterministically with **zero network access** and
**zero external inference**.

Optional model-assisted capabilities are strictly opt-in:

- **Local Ollama embeddings / reranking:** When explicitly enabled via
  environment configuration (for example `LORE_EMBED_PROVIDER=ollama`), Lore sends
  text only to the configured local loopback endpoint (`127.0.0.1` / `localhost`).
- **Remote embedding endpoints:** Disabled by default. Remote non-loopback
  endpoints require both HTTPS and explicit user opt-in
  (`LORE_ALLOW_REMOTE_EMBED=1`). HTTP redirects are disabled on embedding
  requests to prevent accidental credential or payload forwarding.

The installer downloads release files and SHA-256 checksums from GitHub. An MCP
client connected to Lore may send retrieved context excerpts to its configured
model provider as part of that client's normal operation, governed by that
provider's privacy policy. In Claude Code and Codex, a prompt hook can add
relevant excerpts from the current project to a prompt without being asked.

Lore Studio (`lore ui`) is a page served by Lore on `127.0.0.1` while it runs. It
answers only the browser tab that Lore opened, using a key made for that run, and
refuses requests from other websites. The key is passed on the browser's command
line, so another user of the same computer who can list running programs could
see it until Studio is closed.

## Data sharing and sale

Lore does not operate a memory backend, collect the local archive, sell user
data, or share the local archive with advertisers.

## Security, secrets, and deletion

Lore uses restrictive local file permissions where the operating system supports
them, enforces symlink/path containment on local file operations, and wraps
retrieved conversation text as untrusted historical evidence to mitigate indirect
prompt injection.

Lore does not look for or remove secrets in what it stores or recalls. A password
or key that appears in a chat is kept as written and can be recalled into another
agent. If that happens, forget the conversation and change the password or key.
The archive is not encrypted.
Pattern-based redaction applies only to text sent to an optional remote embedding
server, and it is not a guarantee.

Deleting Lore's local data directory (`~/.lore`) removes its archive, WAL, and
caches from that computer. Source transcripts managed by external AI clients must
be deleted separately in those clients if the user wants those originals removed.

Security reports can be sent through the private contact described in
`SECURITY.md`.
