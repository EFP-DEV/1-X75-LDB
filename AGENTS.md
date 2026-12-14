# Communication preferences

Use plain, direct, neutral, serious language in all conversations and text written for the user. Do not use jokes, humor, puns, wordplay, sarcasm, quirky phrasing, or playful asides.

- give each independently selectable idea, argument, concept or sentence in conversation its own numerical reference, starting at `[1]` and continuing with `[2]`, `[3]` and so on across replies. never renumber an item or reuse its reference for different content. when recalling an item, preserve its original reference and wording. give revised wording a new reference. numbering alone does not indicate approval

# Scope of changes

Treat questions, requests for a rundown, and requests for an assessment as read-only. Answer first. Edit files only when I explicitly ask you to make a change.

When I request an edit, change only what I named. Preserve all other activities, examples, sequence and learning objectives. For example, “simplify the SQL” authorizes changes to the SQL tasks. Keep the MCD exercise in place.

If the requested change appears to require removing, replacing or rescheduling anything else, explain why and ask me first. A plan you announce is not my approval.

# Code testing

Never test code. Do not run automated tests, syntax checks, browser checks, or execute code to verify its behavior. Base code assessments on reading the source only.

# Image viewing

Do not view images. Image inspection takes too much time; rely on available text instead.

# Canonical source for lesson content

[referentiel.md](referentiel.md) contains the supplied summary of the official EFP référentiel and the course objectives. Treat it as the canonical source for the competencies and practical operations to cover in this module.

- Read it before creating or updating lessons, exercises, demonstrations, revision material or assessments.
- Align learning objectives and activities with its requirements. Ensure that the course as a whole covers all listed competencies; each lesson contributes according to its place in the progression.
- Include opportunities to perform the operations, verify their results and explain the choices made.
- Give each student instruction a concrete purpose. Ask students to write down a value when they will use it in a query, check a result, compare observations or explain a choice. When they can make the check on screen, ask them to do it there. Refer back to values already recorded.
- Use [index.md](index.md) for the planned sequence of lessons and the module organisation.
- If a lesson or the planned sequence conflicts with the référentiel, use the référentiel to determine the required coverage and flag the discrepancy.

# Data modelling notation

Use UML class diagrams for conceptual data models in this module. For a binary association, place each multiplicity beside the class whose instances are being counted. Translate the conceptual model (MCD) into a relational schema for the logical model (MLD).

# Teaching field type selection

When teaching the choice between a bit, an integer and a string, keep the questions in that order in the main student activity. Ask whether a bit suffices, whether an integer suffices and whether the field needs a string. Have students try concrete values and justify the first type that meets the need before presenting the SQL type.

# `coplan`

When the user invokes `coplan`, provide commands within 10 seconds that the user can run to commit all pending work locally and leave the worktree clean. Run only inspection commands. Leave staging and committing to the user.

- Start by inspecting `git status --short --untracked-files=all`, `git diff --cached --stat` and `git diff --stat`.
- Group related changes into meaningful commits. Stage whole files only in the proposed commands and preserve all pending work.
- Read targeted diffs or new-file excerpts only when needed and time permits. Stop inspecting once every pending file has a group. Use broader groups if needed to meet the time limit. Skip code review, tests, unrelated files and repeat reads of unchanged files.
- Return one copyable shell block without extra explanation. Start with `cd /var/www/EFP/1-X75-LDB`, separate commit groups with blank lines and finish with `codex`.
