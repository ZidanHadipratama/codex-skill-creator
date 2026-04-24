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
