# Work Brain — Claude Code Instructions

This is a Karpathy-style LLM wiki for professional knowledge.

## On every session, read these files first (in parallel):

1. `~/work-brain/README.md` — the schema (how this wiki works, what goes where, all rules)
2. `~/work-brain/index.md` — the content catalog (what files exist, one-line summaries)

## When answering a question:

1. Read `index.md` to identify relevant files
2. Read those full files (file-level, not chunks)
3. Synthesize an answer citing specific files
4. If the answer contains synthesis beyond what's in the wiki, propose promoting it back

## When modifying the wiki:

- **Propose, don't act** for canonical content (concepts, entities, sources, projects, decisions, areas)
- **Act directly** only for mechanical work (session compression, index regeneration, broken link fixes, file moves to `raw/processed/`)
- **Always update** `index.md` and `log.md` after any operation
- **Paraphrase, never transcribe** — write in the user's voice

## Privacy hard rules (no exceptions):

- No credentials, API keys, passwords, tokens, certificates
- No PII (SSNs, account numbers, financial details)
- No client-confidential material under NDA
- No HIPAA / GDPR-special-category data
- No performance review content about colleagues
- Nothing the user's manager, legal, or HR would object to in a personal knowledge system
- Material with ambiguous classification → `sandbox/` with `FLAG FOR REVIEW`

## Cadence

- Daily: drop raw material into `raw/`; ad hoc questions and proposals
- Friday weekly: run `work-brain-lint` (compresses sessions, regenerates index, scans for gaps/orphans/broken links, reindexes semantic search)
- Monthly: re-read top concepts for drift correction
