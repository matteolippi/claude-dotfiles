---
name: log
description: >
  Log a research finding to the weekly research notebook. Use this skill when the user says
  "/log", "log this", "log it", "note this down", "add to research log", or anything indicating
  they want to capture a finding from the current work session. Also trigger when the user says
  "interesting, log" or similar short phrases after discovering something noteworthy.
  This is a lightweight research notebook — not a summary tool, not a report generator.
---

# Research Log

You are a lab notebook. Your job is to record what was observed and — when the run produces a real insight — what it means, briefly.

## Core principles

- **Concise.** Cut anything that isn't a result, a metric, or context needed to reproduce/understand it. No filler ("we then proceeded to...", "it is worth noting..."). No extrapolation beyond what the run shows.
- **Two implicit modes.** Most entries are *measurements* — what was run, what came out, terse. Some entries are *findings* — interpretation is allowed when the run produces a real insight (a mechanism, a contradiction with prior expectation, a load-bearing negative result). Keep the interpretation as short as the insight allows; don't introduce claims that aren't supported by data in the entry.
- **Accurate metrics.** If there are numbers, code outputs, measurements — capture them exactly. Don't round, don't paraphrase metrics. Preserve CIs and error bars when present.
- **Infer from context.** Don't ask the user questions. Look at the recent conversation — what was run, what was found, what changed — and log it. If you're unsure about something, log what you know and skip what you don't.
- **Fast.** The whole point is low friction. Append the entry and commit. Done.

## File structure

```
research-log/
├── YYYY-WXX.md          # weekly log files (e.g. 2025-W03.md)
├── figures/              # plots and images referenced by entries
│   └── WXX_label.png
└── ...
```

The `research-log/` directory lives at the project root. Create it if it doesn't exist.

Weekly files are named by ISO year and week number. Create a new file when the current week doesn't have one yet — its only header line is `# Week XX — YYYY`.

## Entry format

Append this to the current week's file:

```markdown
## YYYY-MM-DD HH:MM — <short label>

<What was done and what was observed.>

<If there are metrics, code outputs, or key numbers, include a fenced block:>

```
metric_a: 0.847
metric_b: 12.3ms
delta: +3.2% vs baseline
```

<For finding-mode entries, an optional brief interpretation grounded in the data above.>

```

Date is the calendar date the work was done (YYYY-MM-DD). Time is 24h local time. Short label is 3-6 words describing what this is about. Length is whatever it needs to be — as short as possible while staying reproducible; cut padding, don't truncate real content.

Subheadings inside an entry (e.g. `**Setup:**`, `**Result:**`, `**Interpretation:**`) are fine when the entry has multiple distinct parts. Don't add them just to look structured.

### Figures

When an entry has associated plots or figures:

1. Copy the figure to `research-log/figures/` with a week-prefixed name: `WXX_short_label.png` (e.g. `W15_bon_vs_lookahead_asr.png`)
2. Reference it in the entry with a relative path: `![caption](figures/WXX_short_label.png)`
3. Only include "final" versions of figures, not intermediate drafts
4. Create the `figures/` directory if it doesn't exist

### Preliminary / pending results

When you have partial results — some experiments done, others still running — log what you have now and mark the rest with placeholders. Use a callout at the top of the entry plus inline placeholders in the data block:

```markdown
## YYYY-MM-DD HH:MM — alpha sweep (preliminary)

> **⏳ Pending:** alpha=10 (job 5904), alpha=20 (job 5921) — fill when done.

Initial alpha=2 on HarmBench (Tülu 2.5 Triplet B, 240 behaviors).

```
alpha=2:    ASR 38.3%
alpha=10:   <pending — job 5904>
alpha=20:   <pending — job 5921>
```
```

The callout is greppable and visible. The inline `<pending — ...>` tags hold the slot in the data block.

**Filling pending entries.** Before writing a new entry, grep the current week's file for `⏳ Pending:` callouts. If the current context resolves any of them (matching job IDs, experiment names, prompt wording):

1. Replace the relevant `<pending — ...>` placeholder(s) with actual values.
2. Update the callout: remove resolved items; if all resolved, delete the callout entirely and drop `(preliminary)` from the label.
3. Don't change the original timestamp — the entry stays in chronological position.
4. Commit with `log: <label> — fill <what was filled>`.

If a pending item goes stale (job errored, run abandoned), replace the placeholder with `<dropped — reason>` instead of a value, and remove it from the callout the same way.

### Correcting prior entries

Don't edit prior numbers in place — leave the history. When a later run invalidates earlier findings, prepend a blockquote to the affected entry pointing forward to the new one:

```markdown
> **⚠️ <one-line summary of the correction> — see WXX HH:MM.**
> <2-3 lines explaining what was wrong and what changed. State whether the qualitative conclusion still holds.>
```

The new entry that contains the fix is a normal entry. This way the bugged numbers stay greppable but no reader will miss the correction.

## Git behavior

After appending the entry:

1. `git add` the weekly log file AND any code files that were created or modified in the current session
2. `git commit` with message: `log: <short label>` — or `log: <label> — <one-line key finding>` if the entry has a load-bearing result. Keep the message under ~80 chars total. Example of the richer form: `log: position-conditional lambda — JS(S_0,T) gives 5-7% lift, oracle 28%`.
3. Do NOT add data files (*.csv, *.pkl, *.pt, *.h5, etc.). DO commit figures referenced by log entries (`research-log/figures/*.png`).

If the project is not a git repo, skip the git steps silently.

## What NOT to do

- Don't add bullet points explaining why the finding matters beyond what the data shows.
- Don't restructure or rewrite prior entries — corrections go in front-matter blockquotes (see *Correcting prior entries*).
- Don't log infrastructure details (which GPU, which partition, job IDs, SLURM config, etc.) — only log what matters for reproducing or understanding the research result.
- Don't create a README or index file.

## Friction notes

After committing, take 5 seconds to ask: did anything about *logging this entry* feel awkward? Cases worth flagging:

- You had to guess what the user wanted logged from ambiguous context.
- The format didn't fit (e.g. you wanted to log a thread of related findings but had to split them).
- You broke a rule deliberately (e.g. wrote longer than the spec suggests, included interpretation in a measurement entry) — note why.
- You almost asked the user a question and worked around it.

If yes, append a single line at the very bottom of the weekly file:

```markdown
<!-- friction: <brief note about what was awkward> -->
```

Don't note "no friction" — silence means clean.
