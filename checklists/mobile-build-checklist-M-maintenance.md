# Track M — Maintenance Tasks (ad hoc, repeatable)

Small repeatable jobs that don't belong to the A–E build tracks. These
replace a retired task catalog; paths and conventions are updated for
this repo (macros live in the per-stream docinfo files —
`source/bookends/docinfo.ptx` for the homepage/notes stream and
`source/book/bookends/docinfo.ptx` for the coursebook, see Track D;
targets come from `project.ptx` — read them, don't assume).
The verification gates (`CLAUDE.md` §4) and PR workflow (§5) apply to
every task and are not repeated below.

## Task M1 — Revise or extend answer keys

**You provide:** which worksheet; which blanks/answers to add, fix, or reword.

1. New-style worksheets (shared conventions): locate the paired
   `<p component="stu">` / `<p component="key">` paragraphs and edit
   both halves together so they stay mirrored — `stu` carries the
   `<fillin>`s, `key` the same sentence with answers as
   `\underline{\textbf{...}}` math.
   Every worksheet is now migrated (Task M6, complete), so this is the
   only mechanism — there is no legacy `<commentary>` path to fall back
   on and none may be reintroduced.
2. New `<fillin>`s get a sensible `@characters` width.

**Accept:** sentinel grep passes (0 student / >=1 instructor); answer
order matches blank order; no "(Fill in: .)" debris — that's the symptom
of answer-text-inside-`<fillin>`.

## Task M2 — Wire in figures (replace placeholders)

**You provide:** image files (for `assets/` or the
existing assets path — check what the repo uses), or a description if a
TikZ `<latex-image>` should be drawn instead.

1. Raster: place the file, replace the placeholder with
   `<image source="..." width="...%"/>`, confirm the publication files
   declare the asset directory.
2. TikZ: replace the placeholder with `<latex-image>`; note in the PR
   that `pretext build -g` (asset generation) was run.
3. Keep captions; remove the `<!-- TODO -->` once resolved.

**Accept:** builds succeed; no broken `source=` paths; never fabricate
an image that wasn't supplied or drawn.

## Task M3 — Build & verify all targets (QA only)

**You provide:** nothing.

1. Run the full verification gate for every HTML target; PDF targets
   only if TeX is available (say so if skipped).
2. Report a pass/fail table plus the visibility grep counts. On a clean
   `main`, post results as a comment — no PR needed.

## Task M4 — Fix a build or schema error

**You provide:** the error text if you have it (optional).

1. Reproduce; capture the real error (filter the harmless asset-dirs
   warning).
2. Common culprits: publication-file schema drift, malformed
   `<md>`/`<mrow>` alignment, unescaped `<`/`&` in math, bad
   `<xi:include>` path.
3. Fix minimally — never restructure working content to paper over an
   error; PR explains the root cause in 1–2 lines.

## Task M5 — Adjust solution/commentary visibility

**You provide:** which element/worksheet; desired student-vs-instructor
behavior.

1. Choose the correct mechanism (`checklists/worksheet-conventions.md`).
   The most common fix is converting an `<example>` that must hide its
   answer into an `<exercise>`.
2. For global toggles, edit the publication files (`<version include>`
   lists, `<exercise-worksheet>` switches) — never per-element hacks.

**Accept:** the targeted content shows/hides exactly as requested,
proven by grep counts in both builds; nothing else changed visibility.

## Task M6 — Migrate a legacy worksheet to the shared conventions

**Status: done. No legacy worksheets remain.** All four were migrated in
PRs #42 (`ws-function-notation`, 6 blocks), #43 (`ws-cross-product`, 8),
#44 (`ws-dot-product`, 9) and #45 (`ws-vectors`, 9 + 2 task solutions).
No `<commentary>` *element* remains anywhere in `source/`, live or
commented out, and CLAUDE.md §7 now prohibits reintroducing one. (The
word still appears in five explanatory XML comments — see the
completion check below, which tests for the element rather than the
string.)

The procedure below is retained as the worked reference for what the
`component="stu"` / `component="key"` split looks like. Do not open a
new M6 PR; there is nothing left to migrate.

1. Each `<fillin>` cluster + its commented-out `<commentary>` block
   (recover the answer text from the comment) → paired
   `<p component="stu">` (blanks) / `<p component="key">` (answers as
   `\underline{\textbf{...}}` math); delete the commentary. The blanks
   inside an `<assemblage>` are migrated in place: the assemblage keeps
   its title and gains the paired paragraphs.
   `source/notes/ws-review-triple-integrals.ptx` is the in-repo
   model — copy its `<p component="stu">` / `<p component="key">` shape.
2. Structures must mirror: every `stu` element has its `key` partner.
3. Worked `<exercise>`s: already in the
   `<statement>`/`<solution>` + `@workspace` form, whose visibility the
   publication files' `<exercise-worksheet @solution="..."/>` already
   controls. Leave them as they are — do NOT re-split them into paired
   `component="stu"` / `component="key"` exercises.
4. `<title>` on `<page>`, exercise titles and `<me>`/`<men>`: already
   handled by the §3a refactor. Verify, don't redo.
5. The `instructor` component is already absent from
   `publication/key-pub.ptx`'s `<version include>` list — no
   action needed there.

**Accept:** all gates pass (well-formedness, schema, build, xref,
sentinel 0 / >=1); no `<commentary>` remains in the migrated worksheet,
commented out or otherwise; student and instructor copies mirror each
other; a reading-check answer that was previously invisible in both
builds now greps 0 in `output/stu` and >=1 in
`output/key`.

**Verified at completion.** Check for the *element*, not the word — a
raw `grep -rn "commentary" source/` matches five prose mentions inside
XML comments (the four migrated worksheets' headers, plus a pointer in
`ws-review-multivariable-functions`) and would mislead you:

```
python3 - <<'EOF'
import glob, xml.etree.ElementTree as ET
bad = [f for f in glob.glob('source/**/*.ptx', recursive=True)
       if any(e.tag == 'commentary' for e in ET.parse(f).iter())]
print(bad or 'no <commentary> elements in source/')
EOF
```

At completion this parsed all 81 `.ptx` files and reported none. Every
migrated file also has equal `component="stu"` and `component="key"`
counts.

## Task M7 — Backlog (raised during the §3a refactor)

Small follow-ups, each its own PR. Not blocking anything.

1. **Vector-bracket notation is inconsistent.** `ws-function-notation`
   uses `\langle …\rangle`; `ws-vectors`, `ws-dot-product` and
   `ws-cross-product` use `[…]`. The coursebook (APEX) uses angle
   brackets. Pick one and sweep — students see these back to back.
2. **`\proj` in `source/bookends/docinfo.ptx` is unusable as written.**
   It is a two-argument `\vec`-style macro
   (`\newcommand{\proj}[2]{\text{proj}_{\,\vec #2}{\,\vec #1}}`), so the
   natural `\proj_{\vb}\va` silently grabs `_` as its first argument.
   `ws-dot-product` works around it with `\operatorname{proj}`. Either
   add `\DeclareMathOperator{\projop}{proj}` alongside the existing
   `\comp` and sweep, or drop the old macro (Task D).
3. **The four `<!-- TODO(geoff) -->` additions need a keep/cut call:**
   `ex-dp-expand` (ws-dot-product p4), `block-cp-parallel`
   (ws-cross-product p3), `ex-fn-isafunction` and `ex-fn-classify`
   (ws-function-notation pp1–2). Each is new content, not a port.
4. **Page breaks were never previewed.** Every worksheet 1–4 gained
   `@workspace` on its tasks and several gained exercises, so the
   printed student copies are longer than before. Walk the `<page>`
   boundaries next time the rendered output is being checked.
5. **`jing` is not installed in the CI container.** The schema gate in
   CLAUDE.md §4 catches structural errors the HTML build tolerates
   silently; add `jing` to `.github/workflows/deploy-pages.yml` (or a
   dedicated validation workflow) so CI runs it too.
6. **`checklists/worksheet-conventions.md` does not mention the §3a
   page format.** That file is byte-identical with `diff-eqs-course`, so
   it cannot be changed here alone. Decide whether the assemblage/
   exercise format is a shared convention (then PR both repos in one
   round) or stays a vector-calc house rule in CLAUDE.md §3a.
