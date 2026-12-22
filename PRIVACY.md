# Lore privacy policy

Effective: December 15, 2026

Lore is local-first software. The Lore memory runtime does not require a Lore
account, does not contain telemetry, and does not send the local memory archive
to Lore or to a Lore-operated server.

## Data Lore reads

When connected, Lore may read local transcripts from supported AI clients stored
on the same computer according to each adapter's declared capabilities (including
built-in adapters such as Codex, Claude Code, Qwen Code, Gemini CLI, Cline,
OpenCode, Continue, and Aider, plus any user-authored declarative adapters under
`~/.lore/adapters/`). Lore can also read a file or export when the user
explicitly asks to import it.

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
provider's privacy policy.

## Data sharing and sale

Lore does not operate a memory backend, collect the local archive, sell user
data, or share the local archive with advertisers.

## Security, redaction limits, and deletion

Lore uses restrictive local file permissions where the operating system supports
them, enforces symlink/path containment on local file operations, and wraps
retrieved conversation text as untrusted historical evidence to mitigate indirect
prompt injection.

Pattern-based secret redaction is provided as a defense-in-depth convenience
filter; it is **not** a complete mathematical privacy guarantee against arbitrary
unstructured secrets or proprietary text.

Deleting Lore's local data directory (`~/.lore`) removes its archive, WAL, and
caches from that computer. Source transcripts managed by external AI clients must
be deleted separately in those clients if the user wants those originals removed.

Security reports can be sent through the private contact described in
`SECURITY.md`.
