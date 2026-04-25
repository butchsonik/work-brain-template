# Work Brain — Template

**A Karpathy-style LLM wiki for professional knowledge — personal research, learning, and reference for senior IC work.**

*Maintained by [your name] + Claude*
*Bootstrapped: YYYY-MM-DD*

> **Using this template:** see [QUICKSTART.md](./QUICKSTART.md). The full thought-leadership writeup is at [this gist](https://gist.github.com/butchsonik/a9e643f69217c1584f407f491e3f22b0).

---

## What this wiki is for

Your professional knowledge: concepts, entities, sources, projects, decisions, and lessons learned in your senior IC role. A compounding second brain that accumulates learning over time.

This wiki has a downstream consumer: a future agent that may answer questions on your behalf, draft Slack/email replies in your voice, summarize meetings — backed by this wiki and (eventually) a separate voice corpus. The quality bar for every note is: **could an agent synthesize a good answer from this content?**

## What this wiki is NOT for

- Team-shared source of truth (that's Notion/Confluence)
- Task management (that's Jira/Linear)
- Operational state and session memory (separate systems)
- Credentials, PII, client-confidential data (see Privacy Rules below)
- Work email or Slack search
- Performance review content about colleagues
- Emotional journaling — sessions are behavioral ("what I did, what I learned"), not personal

## Navigation

- **[index.md](./index.md)** — content catalog of every page, auto-maintained
- **[log.md](./log.md)** — append-only operation log, newest first

## Directory structure

- `concepts/` — atomic notes on ideas. One concept per file. Evergreen notes. Named by the idea, not by the source.
- `entities/` — notes on people, teams, orgs, products, vendors. One per file.
- `sources/` — notes about specific papers, books, articles, talks, meeting insights.
- `projects/` — active work projects with status, goals, decisions, and log.
- `areas/` — ongoing areas of responsibility (long-running, no defined end state).
- `decisions/` — Architectural Decision Records (ADRs). Major decisions with context, alternatives, consequences.
- `retros/` — retrospectives and lessons learned.
- `MOCs/` — Maps of Content. Hub pages linking related notes when a topic grows past 10+ related files.
- `sessions/` — episodic log of what you did and learned. `current-week.md` is append-only; compressed to `weekly/YYYY-W##.md` by the lint task.
- `sandbox/` — in-progress drafts, working memory, quarantined content. Can be deleted freely.
- `raw/` — imported sources awaiting ingestion. Moved to `raw/processed/{YYYY-MM-DD}/` after processing. Immutable — never edit raw sources in place.
- `public/` — hand-authored generalized companions for any content you ever publish. Optional.

## Writing rules (for Claude when maintaining this wiki)

1. **Paraphrase, never transcribe.** Write in the user's voice. Never quote more than one sentence at a time from a source. The whole value of PKM comes from rephrasing in your own words.
2. **Atomic notes.** One concept per file. If a note is trying to cover two ideas, split it.
3. **Dense cross-references.** Use `[[wikilinks]]` liberally. Every concept note should link to 2–5 related notes. Isolated notes are worthless.
4. **Cite everywhere.** Every new fact needs `*Source: [[sources/{source-slug}]]*`.
5. **Extend, don't overwrite.** If a concept note exists, add a new section. Never rewrite existing content without the user's approval.
6. **Concept-oriented naming.** File names describe the idea, not the source. `concepts/agentic-readiness.md` — not `concepts/some-paper-summary.md`.
7. **Update `index.md` and `log.md` after every operation.** No exceptions.
8. **Propose, don't act** for anything modifying canonical concept/entity/source/project content. Mechanical work (compressing sessions, fixing broken links, regenerating the index) can be done directly. Everything else is a proposal that waits for approval.

## Privacy rules

These are **hard rules**. No exceptions.

- NO credentials, API keys, passwords, tokens, certificates
- NO PII (SSNs, DOBs for identification, financial account details)
- NO client-confidential material or anything under NDA
- NO data regulated under HIPAA, GDPR special categories, PCI, or export controls
- NO performance review content about colleagues
- NO anything your manager, legal, or HR would object to in a personal knowledge system
- Material with ambiguous classification goes in `sandbox/` with a `FLAG FOR REVIEW` marker, not in canonical folders. Ask the user in the next ingest report.

## Tasks that operate on this wiki

- **Ingest** (manual): process `raw/` into atomic notes. Triggered by saying "run the ingest task." Natural moments: end of a Claude session with new raw content, start of Friday ritual, ad hoc.
- **Query** (session protocol): read index, read relevant files, answer, propose promotion of synthesis back to wiki.
- **Lint** (weekly, Friday PM): find orphans, broken links, gaps, contradictions; compress sessions; regenerate index.

## Relationship to other systems

This wiki is a **knowledge layer** that complements (does not replace):

| System | Purpose | Relationship to wiki |
|--------|---------|---------------------|
| Notion / Confluence | Team-shared source of truth | Wiki is *your* synthesis of what's there. |
| Jira / Linear | Task management | Wiki is decision and concept residue, not task state. |
| Slack | Conversation, transient by nature | Wiki is what you took from Slack worth keeping. |
| Manager 1:1 doc | Operational state | Wiki is the substrate that makes 1:1 prep faster and richer. |

## Downstream consumer: a personal AI agent

The aspirational project for many users is a personal agent that drafts Slack/email in the user's voice, backed by this wiki. This means:

- Every note should be self-contained enough for an agent to use without reading 10 other files
- Cross-references should be explicit about *why* two concepts relate, not just that they do
- Entity notes should capture the user's perspective and relationship, not just facts
- The quality bar is: **if an agent read only this note and the index, could it give a useful answer?**

---

*Template maintained at [butchsonik/work-brain-template](https://github.com/butchsonik/work-brain-template). Originating thought-leadership writeup: [the gist](https://gist.github.com/butchsonik/a9e643f69217c1584f407f491e3f22b0).*
