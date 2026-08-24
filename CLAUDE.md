# CLAUDE.md — Project Instructions for Claude Code (MA 301 repo)

Read automatically by Claude Code (CLI and the GitHub Action) at the start
of every task. It defines what this repository is, the conventions to
follow, and how to submit work. Keep edits to this file surgical.

When a request says **"Task X"** (e.g., "Task B2"), it refers to a task in
`checklists/mobile-build-checklist.md` and its per-track detail files
`checklists/mobile-build-checklist-{A,B,C,D,E,M}.md`. Open the matching
file and follow its steps and acceptance criteria exactly.

---

## 1. What this repository is

The course site and materials for **MA 301 — Advanced Mathematics for
Scientists and Engineers** (multivariable/vector calculus core), being
modernized from outdated 2015-era materials into PreTeXt. Three content
streams live here:

1. **Homepage/syllabus/notes** — `source/homepage.ptx` (a `<book>`)
   including `source/syllabus.ptx` and shared policy files in
   `source/syllabus/common/`. This one entry point also pulls in the
   notes, so the deployed site is a single document.
2. **Coursebook** — `source/book.ptx`, an adaptation of *APEX Calculus*
   (CC BY-NC 4.0). It is being pruned to the MA 301 chapter subset.
   Separate entry point, separate target.
3. **Guided Lecture Notes (GLN)** — PreTeXt `<worksheet>` files in
   `source/notes/`, collected by `source/notes.ptx` (a `<chapter>`)
   and ported from LaTeX/Beamer decks in `source/notes/legacy/`.
   Student copies have blanks and unworked examples; instructor copies
   reveal everything.

The historical source of truth for course content is the old LaTeX
notes and tests under `source/notes/legacy/` and
`source/tests/legacy/`. The 2015 syllabus `.docx` itself is no longer
in the repo; `docs/ma301-syllabus-2015.md` is the transcription that
replaced it.

## 2. Repository layout (orient before editing)

```
.
├── CLAUDE.md                          <- this file
├── checklists/
│   ├── mobile-build-checklist.md      <- master index + global rules
│   └── mobile-build-checklist-*.md    <- per-track task details (A..E, M)
├── assets/                            <- external assets dir, declared as
│   ├── icons/                           <directories external="../assets"/>
│   └── legacy/figures/                  in source/bookends/docinfo.ptx, so
│                                         @source is icons/... or
│                                         legacy/figures/... (2015-era)
├── docs/                              <- gln-roadmap.md, xref-audit.md,
│                                         ma301-syllabus-2015.md
├── project.ptx                        <- PreTeXt targets (read FIRST)
├── publication/                       <- publication files per target
├── site/                              <- static landing page for the deploy
├── source/
│   ├── homepage.ptx                   <- entry point: the deployed document
│   │                                     (frontmatter + syllabus + notes)
│   ├── bookends/                      <- docinfo (macros, latex-image and
│   │                                     asymptote preambles) + frontmatter
│   ├── syllabus.ptx                   <- syllabus (Task A rewrites this)
│   ├── syllabus/common/               <- shared VMI policies: NEVER edit
│   ├── book.ptx                       <- coursebook entry point (Task B)
│   ├── book/bookends/                 <- book docinfo (APEX macros), front/backmatter
│   ├── book/ptx/                      <- chapters and their sections (the
│   │                                     reference appendix lives inline in
│   │                                     book/bookends/backmatter.ptx)
│   ├── notes.ptx                      <- GLN chapter: <xi:include>s the
│   │                                     worksheets, included by homepage.ptx
│   ├── notes/                         <- GLN worksheets (Task C), plus
│   │                                     legacy/ = the 2015 LaTeX/Beamer decks
│   ├── homework/legacy/               <- 2015-era homework (read-only)
│   ├── tests/legacy/                  <- 2015-era tests (read-only)
│   └── legacy/                        <- 2015-era formula sheets (read-only)
└── .github/workflows/
    ├── claude.yml                     <- this action
    └── deploy-pages.yml               <- Pages deploy (Task E; builds the
                                          deploy targets declared in
                                          project.ptx via `--deploys`)
```

Before any task, run `pretext --version`, read `project.ptx` to learn the
actual target names, and skim the relevant checklist file. Do not assume
target names — read them.

## 3. The guided-notes conventions (Task C core)

The worksheet-authoring conventions are **universal** across this repo
and `geoff-cox/diff-eqs-course`; they live in
**`checklists/worksheet-conventions.md`**, which is kept byte-identical
in both repos. Follow that file exactly; never change it in one repo
without PR'ing the same change to the other.

Course parameters for THIS repo (plug into the shared conventions):

- GLN track: **C**. Worksheets live in `source/notes/` and are
  `<xi:include>`d by `source/notes.ptx`, which `source/homepage.ptx`
  includes in turn — so a worksheet change rebuilds the homepage targets.
  `source/notes/legacy/` holds the 2015 LaTeX/Beamer decks they are
  ported from: historical input, read-only.
- Targets (read `project.ptx`): `homepage` (student HTML, output and
  deploy dir `stu`), `key` (instructor HTML, output and deploy dir
  `key`), and `text` (the coursebook, output and deploy dir `book`).
  All three carry `deploy-dir`, so `pretext build --deploys` builds all
  three and the coursebook is now part of every CI run. There is no
  standalone notes target and no PDF target.
- Publication files: `publication/homepage-pub.ptx`
  (`<version include="html stu"/>`) and `publication/key-pub.ptx`
  (`<version include="html key"/>`); `publication/publication-book.ptx`
  serves the `text` target. Neither homepage list carries `instructor`,
  `notes` or `example-solution` — nothing in the source uses those
  components any more.
- Output and staging: targets build into `output/<target-dir>`, and
  `pretext deploy --stage-only` assembles them under the project's
  `stage` directory — `output/stage` unless `project.ptx` sets a
  `stage` attribute on `<project>`. Ask the CLI rather than assuming:
  `Project.parse(Path(".")).stage_abspath()`.
- The coursebook is IN-REPO (`source/book/`, the APEX adaptation);
  worksheet example equations must never be copied from it.

### 3a. Worksheet page layout (this repo's house format)

Beyond the shared conventions, every worksheet in this repo is built
from **titled `<assemblage>` boards, each followed by an `<exercise>`**.
`ws-vectors.ptx` is the reference implementation; `ws-function-notation`,
`ws-dot-product` and `ws-cross-product` follow it.

- **A board of theory is an `<assemblage>` with a `<title>`.** The title
  carries the heading. Do NOT write `<p><alert>I. Definition.</alert></p>`
  style roman-numeral headers, and do not use `<definition>` or
  `<theorem>` for guided-notes boards — an assemblage that students can
  see is the whole point.
- **Boards are normally followed by an `<exercise>`** (a board that
  only introduces notation may stand alone). A single problem is one
  `<exercise>` whose `<statement>` holds the prompt, then a
  `<p component="stu" workspace="Xin"/>`, then a `<p component="key">`
  with the answer — never a `<solution>`, and never a duplicated
  `<exercise component="stu">`/`<exercise component="key">` pair (see
  the shared conventions, mechanism 2). A set of problems is one
  `<exercise>` with an `<introduction>` and one `<task>` per problem,
  each task's `<statement>` built the same way. Put the shared
  instruction in the `<introduction>`, not in every task.
- **Blanks are always `<fillin characters="N"/>`**, in prose and inside
  `<m>`/`<md>` alike. The `\fillin[N]` spelling is not used here.
- **No `<title>` on exercises** unless it is essential to the statement.
  The assemblage titles carry the headings; space is precious.
- **Figures are embedded `<latex-image>` TikZ**, not bitmaps, with a
  `<shortdescription>` for screen readers. 3-D figures use the repo's
  standard axonometric frame,
  `x={(-0.72cm,-0.42cm)}, y={(1cm,-0.28cm)}, z={(0cm,1cm)}`.
  In that frame `+x` renders down-left, so choose vectors accordingly.
  Every macro in `source/bookends/docinfo.ptx` is available inside a
  `<latex-image>`. **Never put `\documentclass` in
  `<latex-image-preamble>`** — PreTeXt supplies its own, and a second one
  fails every latex-image in the project.

**Legacy worksheets — migration complete.** The four oldest worksheets
(`ws-function-notation.ptx`, `ws-vectors.ptx`, `ws-dot-product.ptx`,
`ws-cross-product.ptx`) follow the house format above AND the shared
conventions. Task M6 finished the job: every commented-out
`<commentary>` answer block became a
`<p component="stu">` / `<p component="key">` pair, so the reading-check
answers now reach the instructor copy instead of neither build. **No
`<commentary>` element remains anywhere in `source/`, live or commented
out, and none may be added** — the element is dead in this repo, not
merely legacy. For the canonical shape see `ws-vectors.ptx` or
`ws-dot-product.ptx` — those two are the models, and `ws-curves.ptx`,
`ws-gradient.ptx` and `ws-vector-fields.ptx` now match them.
`ws-function-notation.ptx`, the four `ws-review-*` worksheets and the
seven Section 2 worksheets are NOT yet models: they still carry `<solution>`
elements, duplicated `component="stu"`/`"key"` exercise pairs, or
roman-numeral `<alert>` headers, and are the remaining sweep. MA 311's
`source/notes/ws-what-is-a-de.ptx` in `geoff-cox/diff-eqs-course`
remains the cross-repo reference.

## 4. Verification gates (mandatory before every PR)

1. **Well-formedness** — for every touched `.ptx`:
   `python3 -c "import xml.etree.ElementTree as ET; ET.parse('FILE'); print('OK')"`
2. **Schema** — validate the whole document against the PreTeXt RELAX NG
   schema. This catches structural errors (bad `<assemblage>` nesting, a
   `<latex-image>` in the wrong place) that the HTML build tolerates
   silently:
   ```
   SCHEMA=$(ls -d ~/.ptx/*/core/schema/pretext.rng | head -1)
   xmllint --xinclude --nonet source/homepage.ptx \
     | sed -E 's/ xml:base="[^"]*"//g' > /tmp/flat.xml
   jing "$SCHEMA" /tmp/flat.xml
   ```
   The `sed` strips the `xml:base` attributes `xmllint` stamps on during
   xinclude; they are not in the schema and would otherwise produce one
   error per included file. **No output means it passed.** Needs `jing`
   and `xmllint`; if `jing` is unavailable, say so in the PR — the CLI
   skips this check silently when it cannot find it.
3. **Build** — `pretext build <target>` for every affected target, from
   the repo root. Filter the known-harmless warning:
   `... 2>&1 | grep -v 'asset directories'`. Any remaining warning or
   error must be fixed or explained in the PR. Building requires TeX
   (for `<latex-image>`) and Asymptote; if either is missing in your
   environment, say so in the PR rather than passing `--no-generate`
   silently.
4. **Xref integrity** (Task B especially) — the build log must contain
   zero unresolved cross-reference warnings.
5. **Visibility split** (worksheets) — pick a sentinel phrase that exists
   only in `component="key"` prose (worksheets carry no `<solution>`),
   then:
   `grep -c "SENTINEL" output/stu/<file>.html`  -> must be 0
   `grep -c "SENTINEL" output/key/<file>.html`  -> must be >= 1
   Structural tags are unreliable sentinels; use answer-specific prose.
   Also confirm the blanks still render on the student copy. Do not
   expect the `<fillin>` counts to match: the M6 stu/key pairs swap a
   blank for its answer, so the student build legitimately carries more
   `<fillin>`s than the instructor build. What must hold is that no
   element with class `solution` reaches the student build.

Paste the literal command output into the PR's "Verification evidence"
section. A PR without evidence is incomplete.

## 5. PR workflow

- Never push to `main`. Branch as `claude/<task-id>-<slug>`, open a PR
  using the repo PR template, one Task per PR.
- Keep PRs reviewable from a phone: prefer several small PRs over one
  large one. Task B in particular is staged (B1 report -> B2 prune ->
  B3 reroute -> B4 appendix) — do not combine stages.
- Merge staged PRs parent-before-child, and target each stage's PR at
  `main`. Do NOT open a later stage against the previous stage's branch
  (a stacked base): if the parent merges first, GitHub may merge the
  child into the now-stale intermediate branch instead of `main`, landing
  the parent's changes without the child's fix and leaving `main` broken
  (e.g. B2's deletions on `main` without B3's xref reroutes). If a stage
  must be built on an unmerged parent, wait for the parent to reach
  `main`, then branch the next stage from an up-to-date `main`.
- `deploy-pages.yml` builds every PR and publishes nothing from one.
  Link its Actions run in the PR: it runs `pretext build --deploys` in a
  TeX-and-Asymptote image, so it is the authority on gate 3 whenever you
  could not build locally. GitHub Pages moves only on a push to `main`
  or a manual `workflow_dispatch`, never from a PR.
  (Branch previews behind a `preview` label were removed in August 2026,
  along with the label itself. They published a branch over the live
  site, and because both jobs sat behind the label, an unlabelled PR
  built nothing at all.)
- Respond to review comments on the same branch; re-run all gates after
  every revision.

## 6. Improve, but itemize

The source material is a decade old and known to be flawed or incomplete.
You are expected to exercise judgment and actively improve it: deepen
shallow treatments, add motivating examples and practice problems, fix
mathematical or typographical errors, strengthen connections between
sections, and propose effective or creative pedagogical ideas.

The contract: **every substantive improvement is itemized in the PR's
"Improvements" section**, and genuinely uncertain editorial calls get a
`<!-- TODO(geoff): ... -->` comment in the source plus a line under
"Open questions". Faithful conversion is the baseline; silent deviation
from it is prohibited.

## 7. Prohibited

- Editing anything under `source/syllabus/common/` (shared VMI
  policy text is inherited unchanged).
- Editing anything under a `legacy/` directory — `source/notes/legacy/`,
  `source/tests/legacy/`, `source/homework/legacy/`, `source/legacy/`
  and `assets/legacy/`. These are the 2015-era notes, tests, homework,
  formula sheets and figures: historical inputs, read-only. (They lived
  under `outdated-material/` before the August 2026 restructuring.)
- Removing the APEX Calculus attribution, copyright, or CC BY-NC license
  text from the coursebook front matter. The adaptation must stay
  properly attributed.
- Putting answers inside `<fillin>`; using `<example>` where the answer
  must hide; writing `<commentary>` elements (none remain in
  `source/`; Task M6 removed the last of them); a `component="stu"`
  element without its mirrored `component="key"` partner (or vice
  versa); `<title>` on `<page>`;
  `<me>`/`<men>` in new worksheets.
- Roman-numeral `<alert>` section headers, `<definition>`/`<theorem>`
  wrappers, or `\fillin[N]` in a worksheet — see the house format in
  §3a. A board of theory is a titled `<assemblage>`.
- `\documentclass` inside `<latex-image-preamble>`. PreTeXt wraps each
  `<latex-image>` in its own standalone document and inserts the preamble
  after that `\documentclass`; a second one raises "Two \documentclass
  or \documentstyle commands" and fails EVERY latex-image in the
  project. This has happened once already.
- Defining LaTeX macros anywhere except the per-stream
  `bookends/docinfo.ptx` files (`source/bookends/` for the homepage and
  notes, which share one docinfo, and `source/book/bookends/` for the
  coursebook; see Task D).
- Merging your own PRs, force-pushing, or rewriting history on `main`.
