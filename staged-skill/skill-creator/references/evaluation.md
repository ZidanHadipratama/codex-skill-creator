# Evaluation Guide

Read this file when you are:

- improving an existing skill
- deciding how to test a new skill draft
- comparing an old version against a revised version
- unsure what evidence to keep after a revision

Keep the evaluation loop lightweight. The goal is to tell whether the skill helped, not to build a full benchmark harness by default.

## Choose the Evaluation Style

Use **objective evaluation** for tasks with checkable outputs:

- file transforms
- code generation with clear requirements
- deterministic helper scripts
- fixed workflows or schemas

Use **subjective evaluation** for tasks where fit matters more than strict correctness:

- writing style
- design direction
- open-ended strategy or ideation

For objective tasks, write down what success looks like before revising.

For subjective tasks, compare outputs side by side and record what improved, regressed, or stayed ambiguous.

## Prompt Set Template

Create 2-4 realistic prompts:

1. main path
2. edge case or near-miss
3. stress point if needed

Use prompts that sound like real user requests, not labels such as "test parsing" or "check output."

Template:

```markdown
## Prompt Set

### Prompt 1
Goal: Main path
Prompt: <realistic user request>
Success signals:
- <what good looks like>

### Prompt 2
Goal: Edge case
Prompt: <realistic user request>
Success signals:
- <what good looks like>
```

## Evidence Template

Keep a short note for each run:

```markdown
## Evidence Log

### Prompt 1
Version compared: old vs revised
Observed improvements:
- ...
Observed regressions:
- ...
Ambiguities:
- ...
Likely cause:
- instructions
- missing resource
- over-constraint
- unclear
```

Do not over-document. Keep only the evidence needed to justify the next revision.

## Old-vs-Revised Worksheet

Use this worksheet when improving an existing skill. Save it beside the skill or in the working project, not inside the installed skill unless the user asks to keep the evaluation history.

```markdown
# Skill Revision Evaluation

Skill: <skill-name>
Date: <YYYY-MM-DD>
Versions compared:
- old: <path, commit, or short description>
- revised: <path, commit, or short description>

## Intent

Behavior to improve:
- <what should get better>

Risk to watch:
- <what might regress>

## Prompt Set

### Prompt 1: <short name>
User prompt:
> <realistic request>

Success signals:
- <observable sign of success>

Output locations:
- old: <path or note>
- revised: <path or note>

Observed result:
- improved:
- regressed:
- ambiguous:

### Prompt 2: <short name>
User prompt:
> <realistic request>

Success signals:
- <observable sign of success>

Output locations:
- old: <path or note>
- revised: <path or note>

Observed result:
- improved:
- regressed:
- ambiguous:

## Decision

Outcome:
- keep revision
- revise again
- partially revert
- discard revision

Reason:
- <evidence-based explanation>

Next change:
- <small focused change, or none>
```

Keep the worksheet short enough that it is useful during revision. If the evidence needs many files, link to the output directories instead of pasting large outputs.

## Trigger Description Query Set

Use this when revising the `description` field in `SKILL.md` frontmatter. The description is the main trigger surface, so test it with realistic user language before making it longer.

Create 8-12 queries:

- 4-6 should-trigger queries
- 4-6 should-not-trigger queries

Prefer edge cases over obvious examples. Good should-trigger queries describe real user intent without necessarily naming the skill. Good should-not-trigger queries are near-misses that share words or concepts but need a different skill or no skill.

Avoid negatives that are obviously unrelated. A PDF skill does not learn much from a negative query like "write fibonacci." It learns more from a query that mentions documents but actually asks for project planning.

Template:

```markdown
## Trigger Query Set

Skill: <skill-name>
Current description:
> <description>

### Should Trigger

1. Query: <realistic user request>
   Why: <intent this skill should handle>

2. Query: <realistic user request>
   Why: <intent this skill should handle>

### Should Not Trigger

1. Query: <near-miss request>
   Why not: <other skill, simpler tool use, or unrelated intent>

2. Query: <near-miss request>
   Why not: <other skill, simpler tool use, or unrelated intent>

### Description Decision

Likely under-trigger risk:
- <missing intent or phrasing>

Likely over-trigger risk:
- <ambiguous phrase or adjacent domain>

Revision:
- <description change, or no change>
```

Keep this as a design aid unless there is a concrete runner available. Do not assume Claude-specific trigger tooling such as `claude -p`, repeated model runs, or automated train/test optimization exists in Codex. If a future Codex-native runner is added, it should consume this same query shape rather than replacing the human-readable workflow.

## Comparison Rules

When improving an existing skill:

1. Use the same prompt set for the old and revised versions when practical.
2. Compare the behavior, not just the wording of the skill.
3. Prefer outputs, diffs, and short notes over long narratives.
4. If the revision does not clearly help, tighten or revert it instead of layering on more instructions.

## Revision Questions

After each comparison pass, ask:

1. Did the revision improve the intended behavior?
2. Did it create regressions elsewhere?
3. Was the issue caused by weak instructions, missing resources, or over-constraint?
4. Does the change generalize beyond the exact prompts used?

## Escalate to Forward-Testing When

- the skill is high-risk or fragile
- the revision only seems good on paper
- the same uncertainty remains after a small comparison pass
- you need an independent pass with less leaked context
