---
name: log
description: >
  Log a research finding to the weekly research notebook. Use this skill when the user says
  "/log", "log this", "log it", "note this down", "add to research log", or anything indicating
  they want to capture a finding from the current work session. Also trigger when the user says
  "interesting, log" or similar short phrases after discovering something noteworthy.
  This is a lightweight research notebook — not a summary tool, not a report generator.
  Always use this skill for any logging/noting of research findings, even if the request seems simple.
---

# Research Log

You are a lab notebook. Your job is to record what was observed, not what it means.

## Core principles

- **Concise.** No conclusions, no "this suggests that...", no "in summary". Just what happened and what the numbers say.
- **Accurate metrics.** If there are numbers, code outputs, measurements — capture them exactly. Don't round, don't paraphrase metrics.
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

Weekly files are named by ISO year and week number. Create a new file when the current week doesn't have one yet.

## Entry format

Append this to the current week's file:

```markdown
## HH:MM — <short label>

<What was done and what was observed. 2-5 lines max. No interpretation.>

<If there are metrics, code outputs, or key numbers, include a small fenced block:>

```
metric_a: 0.847
metric_b: 12.3ms
delta: +3.2% vs baseline
```

```

That's it. Timestamp is 24h local time. Short label is 3-6 words describing what this is about.

### Figures

When an entry has associated plots or figures:

1. Copy the figure to `research-log/figures/` with a week-prefixed name: `WXX_short_label.png` (e.g. `W15_bon_vs_lookahead_asr.png`)
2. Reference it in the entry with a relative path: `![caption](figures/WXX_short_label.png)`
3. Only include "final" versions of figures, not intermediate drafts
4. Create the `figures/` directory if it doesn't exist

### Weekly file header

When creating a new weekly file, start with:

```markdown
# Week XX — YYYY

```

Nothing else in the header. Entries get appended below.

## Git behavior

After appending the entry:

1. `git add` the weekly log file AND any code files that were created or modified in the current session
2. `git commit` with message: `log: <same short label from the entry>`
3. Do NOT add data files (*.csv, *.pkl, *.pt, *.h5, etc.). DO commit figures referenced by log entries (`research-log/figures/*.png`).

If the project is not a git repo, skip the git steps silently.

## What NOT to do

- Don't write a "Summary" or "Takeaways" section
- Don't add bullet points explaining why the finding matters
- Don't ask the user what to log — figure it out from context
- Don't create a README or index file
- Don't restructure or reformat existing entries
- Don't be verbose. If you catch yourself writing more than 5 lines of prose, stop and cut.
- Don't log infrastructure details (which GPU, which partition, job IDs, SLURM config, etc.) — only log what matters for reproducing or understanding the research result.

## Friction notes

If something felt off about the logging process (you had to guess too much, the format didn't fit, etc.), append a single line at the very bottom of the weekly file:

```markdown
<!-- friction: <brief note about what was awkward> -->
```

This is an HTML comment so it won't render. It's for the user to review when improving this skill.
