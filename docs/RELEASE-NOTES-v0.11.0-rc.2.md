# Lore v0.11.0-rc.2 — Release Notes

## Highlights

- **Evidence-first `lore_recall` default (`pack_style="evidence"`):** Delivers attributed, conversation-grouped `±1` evidence windows filled to the caller's `max_chars` budget, fusing `SearchSmart` with plain lexical BM25 backfill via reciprocal rank fusion. The previous compiled layout remains available via `pack_style="compiled"`.
- **Major downstream accuracy & safety improvements:** On the frozen public evaluation suite (LongMemEval-S + LoCoMo-10, 8,000-character budget), `v0.11.0-rc.2` achieves **+18.3 points** over `v0.11.0-rc.1` on `qwen3.5:4b` (54.9% vs 36.6%, *p* < 10⁻⁸) and **+21.7 points** on `qwen3.5:9b` (65% vs 43%, *p* = 0.0044), matching or exceeding the plain BM25 reference (58.0% vs 55.0% on LoCoMo 4B; 65% vs 62% pooled 9B) while producing fewer unsupported assertions (53 vs 61 on 4B).
- **Witness-dominance speaker binding & tighter premise verification:** Cuts LoCoMo end-to-end adversarial false-support rate from 58.3% down to 41.6% (ROC-AUC 0.627) while always preserving relevant evidence delivery.
- **2.9× faster cold delivery & race-free cache snapshots:** Defers archive-wide `FormKnowledge` on ordinary factual evidence recalls, replaces O(N²) conflict and migration scans with token-posting indices, adds literal prefilters before formation regexes, and uses copy-on-refresh index snapshots (`RefreshedSnapshot`) so concurrent MCP readers never observe partial mutations.
- **Directional date bounds & continuation fidelity:** Properly interprets `"before today"`, `"until <date>"`, `"since <date>"`, and `"between <d1> and <d2>"` instead of clipping them to a single calendar day; topic-free continuation queries (`"continue where we left off"`) return `ContinuationVerdict` without false lexical insufficiency.
- **Unit-comparable conflict notes:** Filters out mismatched-unit false conflicts (such as comparing a duration against a numbered list item) while preserving genuine port, duration, size, and parameter changes.
- **Complete third-party licensing:** Embeds the full Open English WordNet 2026 CC-BY-4.0 attribution and verbatim `WNDB_License.txt` in `THIRD_PARTY_NOTICES.txt`.

## Installation & Upgrade

1. **Fresh install:**
   - Linux/macOS: `curl -fsSL https://loredev.co/install.sh | bash`
   - Windows: `irm https://loredev.co/install.ps1 | iex`
   - The installer runs `lore setup`, which connects detected agents and imports their local history.
2. **Upgrading from `v0.10.0-alpha.24` or `v0.11.0-rc.1`:**
   - Stop running `lore-mcp` instances (which compacts any pending WAL frames into `~/.lore/archive.json`).
   - Back up `~/.lore/archive.json`.
   - Install the new binary and run `lore doctor` to verify archive health, cache validation mode, and adapter counts.
3. **Rollback:**
   - Stop `lore-mcp` so pending WAL frames fold into `archive.json`, then reinstall the prior release binary. Delete `~/.lore/archive.json.search-index` if downgrading across search-index versions (it rebuilds automatically).

## Troubleshooting

- **Missing local history:** Run `lore doctor` to verify detected client transcript directories and workspace IDs. Ordinary cloud chat sessions in Claude Desktop / ChatGPT Desktop are not exposed via MCP and require an explicit checkpoint or export.
- **Stale cache after external edit:** `archiveCache` verifies full file contents (SHA-256 ≤ 4 MiB, CRC32C ≤ 256 MiB) and WAL state on every load; run `lore doctor` if an archive exceeds 256 MiB (`stat_and_gen_only` mode).
- **Windows / macOS execution blocked:** Windows builds are not code signed and macOS builds are not notarized. Smart App Control, managed devices or Gatekeeper can block them. Keep those protections on. On macOS you can allow the one file in System Settings, Privacy & Security. Smart App Control has no exception for a single app, so on those PCs wait for a signed build.

## Known Limitations

- **Signing:** Windows builds are not code signed and macOS builds are not notarized by Apple. Checksums, an SBOM and build details are published with every release.
- **Verifier false support:** While witness-dominance speaker binding substantially reduced LoCoMo false support (58.3% → 41.6%), deterministic verification is not a proof of truth; treat `verdict` as advisory metadata alongside cited excerpts.
- **Cross-domain experience transfer:** Structural experience extraction and counterfactual advice are preserved as capped advisory notes; on synthetic experience transfer tasks, evidence-first Lore improved +22.7 to +31.8 points over `amp2` (63.6% 4B / 68% 9B) but still trails unannotated BM25 when an evaluation harness appends `sufficient_evidence=false` for novel transfer entities.
