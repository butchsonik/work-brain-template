# Quickstart

How to use this template to bootstrap your own work-brain in under an hour.

> Read the [thought-leadership writeup](https://gist.github.com/butchsonik/a9e643f69217c1584f407f491e3f22b0) first if you want the full why. This file is the how.

---

## 1. Fork and rename

```bash
gh repo fork butchsonik/work-brain-template --clone --remote=false
mv work-brain-template ~/work-brain
cd ~/work-brain
```

Optionally point the repo at your own private GitHub:

```bash
git remote rm origin
gh repo create <your-handle>/work-brain --private --source=. --remote=origin --push
```

## 2. Personalize

Open `README.md` and replace `[your name]` and `YYYY-MM-DD` with your name and today's date.

Open `CLAUDE.md` — same thing where applicable.

## 3. Move the skill files into Claude Code

```bash
mkdir -p ~/.claude/skills/work-brain-ingest ~/.claude/skills/work-brain-lint
mv skills/work-brain-ingest.md ~/.claude/skills/work-brain-ingest/SKILL.md
mv skills/work-brain-lint.md ~/.claude/skills/work-brain-lint/SKILL.md
rmdir skills
```

Verify Claude Code picks them up: open a session, type "run the ingest task" — it should respond by reading the schema files first.

## 4. Customize the sample notes (or delete them)

The sample files in `concepts/`, `entities/`, `projects/`, `decisions/` are illustrative templates. Either:
- Replace their contents with your own actual notes (recommended), or
- Delete them and write your own from scratch.

Don't leave the samples as-is — they'll pollute your search results.

## 5. Seed 5–10 real concept notes

This is the most important step. Write concept notes about things you actually have opinions on. Suggested seeds for a senior PM:

- `concepts/your-operating-thesis.md`
- `concepts/your-buy-vs-build-criteria.md`
- `concepts/your-prioritization-framework.md`
- `concepts/your-stakeholder-management-model.md`
- `concepts/your-hiring-rubric.md`
- `concepts/your-decision-cadence-philosophy.md`

For each: title, italic summary, body in your voice, **2–3 wikilinks to other concepts** so the graph isn't fragmented from day one.

## 6. Set up semantic search

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python3 wiki_search.py index
python3 wiki_search.py stats
```

Run a sanity-check semantic query against one of your seed concepts:

```bash
python3 wiki_search.py search "your-anchor-concept" --semantic
```

## 7. (Optional) Set up the airlock

Skip unless you plan to publish parts of this wiki publicly.

If you do:

1. Edit `.export/glossary.txt` and add your specific forbidden terms — employer name, top customers, internal codenames, key colleague names. The file has commented categories to guide you.
2. Test: write a dummy file at `public/test.md` containing one of your forbidden terms. Run `~/work-brain/.export/export.sh` (dry-run). Verify it hard-fails with the term in the diff. Delete the dummy.
3. Create a private mirror repo on GitHub: `<your-handle>/work-brain-mirror`.
4. Set `WORK_BRAIN_MIRROR_REMOTE` env var to its SSH URL.
5. Set up an SSH deploy key on the mirror repo and configure your work laptop's `~/.ssh/config` to route the mirror through it. (See the gist for details.)
6. Run `~/work-brain/.export/export.sh --push`.

## 8. Daily integration

Add a wiki status section to your daily-digest or weekly-briefing skill (if you have one) so you see new notes / orphans / lint findings each morning. Or just remember to run `work-brain-lint` every Friday.

## 9. First lint run

After you've written your seed concepts:

```bash
# In Claude Code:
"run the lint task"
```

Lint will inventory, scan for orphans and broken links, propose any gap candidates, and reindex semantic search.

---

## What to expect

- **Week 1:** the system feels like overhead. Trust it.
- **Month 1:** first time the wiki saves you 30 minutes of meeting prep.
- **Month 3:** the leverage is obvious. You stop trying to remember things.
- **Month 12:** you wonder how you operated without it.

The compounding curve is real and steep, but it starts low. Don't expect ROI in week one. Don't try to be complete. Five great cross-linked concepts outrun fifty shallow ones.

---

*Questions / improvements: file an issue at [butchsonik/work-brain-template](https://github.com/butchsonik/work-brain-template/issues).*
